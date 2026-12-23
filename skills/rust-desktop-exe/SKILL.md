---
name: rust-desktop-exe
description: Build Rust programs delivered as runnable Windows .exe files — plain Rust CLI tools, or Tauri v2 desktop apps with a window when a GUI is needed. Enforces idiomatic Rust (ownership discipline, Result/Option error handling, cargo fmt/clippy/test quality gates) and the full build-and-bundle workflow so the deliverable is a verified .exe, never a web page. Use when the user asks for a Rust program, a desktop tool, an .exe, Tauri, cargo, or 打包/桌面程序/小工具 in a Rust context.
---

# Rust Desktop EXE Builder

The user wants a **program they can run** — a Windows `.exe` (plus installer for a GUI) — not a web page or source alone. Report its path and size. Read §5 before promising a binary this host cannot produce.

## 1. Non-negotiable rules
1. **Never claim success without build evidence.** "Done" requires this session's actual `cargo build --release` output and the exe on disk. Never narrate an unrun build.
2. **UI approval is an absolute gate.** No packaging — no `tauri build`, no installer, no exe hand-off — until the user explicitly approves the UI. No self-approval: with no user present, finish the code and the UI preview, then stop and state what you await.
3. **Keep it small.** CLI work needs no GUI framework; prefer std; every crate must earn its place.

## 2. Choose the shape
**CLI tool, batch job, file/network utility** → plain Rust binary (`cargo new`). **Window, buttons, forms** → **Tauri v2** (web frontend + Rust backend). User names another stack → follow the user. Don't hand-roll a GUI in pure Rust unless asked, and don't ship Tauri for a job a 200-line CLI solves.

## 3. Idiomatic Rust
- **Ownership:** borrow (`&T`, `&mut T`) for reading/in-place work, pass by value to store or transfer. **Never `clone()` just to silence the borrow checker** — restructure (split borrows, scope blocks, return values). `Rc`/`Arc`/`RefCell`/`Mutex` only when shared ownership is genuinely in the design.
- **Errors:** `Option` for normal absence, `Result` for expected failures, `panic!` only for violated invariants. Binaries use `anyhow`, libraries define real error types with `thiserror`. No `unwrap()`/`expect()` on paths user input or the environment can reach.
- **Types:** enums over bool flags or stringly-typed states; newtypes when units or ids could be confused; concrete types over speculative traits/builders — abstract only for actual variation.
- **Style:** readable iteration and `match` over clever combinator chains; exhaustive matches over catch-alls that hide new variants; narrow visibility.
- **Tools own their jobs:** rustfmt formats, clippy checks idiom, the compiler checks memory. Fix a lint — never `#[allow]` it without a written reason.

## 4. Quality gates — before handing back any Rust code
```bash
cargo fmt --check
cargo clippy --all-targets --all-features -- -D warnings
cargo test
```
All three must pass; fix causes and re-run; report the outputs, not just the conclusion.

## 5. Environment branches — decide the deliverable first
State your branch in your first response, before writing code.

| Host | Deliverable |
|---|---|
| **Windows** | Full build: `cargo build --release`, `npm run tauri build`, portable exe, NSIS/MSI installer. |
| **Linux** | CLI: real Windows exe via cross-compilation (§9). Tauri: **cannot bundle locally** — deliver the project + a GitHub Actions workflow (`windows-latest`) that builds and uploads the exe as an artifact. |
| **No Rust toolchain** (container, phone agent, web sandbox) | Frontend preview and code only. State plainly that the build must happen on one of the hosts above; deliver the project + a one-click build script (`build.ps1`/`build.sh`) + the CI workflow. |

Never claim a lower branch produced a binary: a project plus a script is honest; a fabricated "build succeeded" is not.

## 6. Plain CLI workflow
`cargo new <name>` (edition 2021+) → implement with §4 gates → add the release profile (`[profile.release]` with `lto = true`, `codegen-units = 1`, `strip = true`) → `cargo build --release` → `target/release/<name>.exe` → smoke-test `--help` and show the output.

## 7. Tauri v2 workflow
Prerequisites: stable Rust (MSVC toolchain on Windows), Node.js, WebView2 (preinstalled on Win 11 / recent 10).

**UI first, package last — HARD GATE.**
1. Build the frontend with the backend stubbed, then show it before any packaging: local → `npm run tauri dev` (real window, hot reload); remote/web/phone → serve the preview or render screenshots at the target window size.
2. **STOP and wait for explicit approval.** Apply feedback and re-show; each iteration is a preview refresh, never a build. With no user present, stop here and report that the UI awaits sign-off.
3. Only after approval: finish the backend, then bundle. Later UI changes return to preview mode.

**Build and bundle:**
1. `npm create tauri-app@latest` — a light frontend beats a heavy one.
2. Frontend in the project root (`dist`); all real work in `src-tauri/`. The frontend is display and input only.
3. `#[tauri::command]` handlers registered in `tauri::Builder::invoke_handler`, called via `invoke()`, returning `Result<T, String>` so failures reach the UI instead of panicking.
4. **Capabilities:** declare every plugin/core permission in `src-tauri/capabilities/*.json`. **A command or plugin that fails at runtime is usually a missing capability entry — check there before debugging code.**
5. **No console window:** the scaffold's `src-tauri/src/main.rs` carries `#![cfg_attr(not(debug_assertions), windows_subsystem = "windows")]`; verify it survived your edits before packaging. For a non-Tauri Rust GUI binary, put `#![windows_subsystem = "windows"]` at the crate root.
6. Set name, reverse-DNS `identifier`, window size and bundle targets in `tauri.conf.json`, plus a real icon (`npm run tauri icon`).
7. **Offline install:** `"webviewInstallMode": { "type": "embedBootstrapper" }` under `bundle.windows` ships the WebView2 bootstrapper instead of downloading it at install time, which fails without network.
8. `npm run tauri build` → `src-tauri/target/release/<app>.exe` plus `bundle/` installers (NSIS `*-setup.exe`, MSI). Ship the installer; mention the portable exe. Launch the exe once: window opens, no console behind it, no missing-WebView2 error, main feature works.

## 8. Minimal working example
```
my-app/
├─ package.json  index.html  src/     # frontend → dist/
└─ src-tauri/
   ├─ Cargo.toml  build.rs  tauri.conf.json
   ├─ capabilities/default.json
   └─ src/main.rs (windows_subsystem)  src/lib.rs (commands)
```
```json
{
  "$schema": "https://schema.tauri.app/config/2",
  "productName": "My App",
  "identifier": "com.example.myapp",
  "build": { "frontendDist": "../dist", "devUrl": "http://localhost:1420" },
  "app": { "windows": [{ "title": "My App", "width": 900, "height": 640 }] },
  "bundle": {
    "targets": ["nsis", "msi"],
    "windows": { "webviewInstallMode": { "type": "embedBootstrapper" } }
  }
}
```
`capabilities/default.json` — every plugin call needs its permission here:
```json
{ "$schema": "../gen/schemas/desktop-schema.json", "identifier": "default",
  "windows": ["main"],
  "permissions": ["core:default", "dialog:default", "fs:allow-read-text-file"] }
```
Completion report, filled with this session's real output:
```
Quality gates  fmt clean · clippy 0 warnings · test 12 passed, 0 failed
Build          npm run tauri build — Finished `release` in 4m12s
Deliverables   src-tauri/target/release/my-app.exe  8.4 MB (portable)
               src-tauri/target/release/bundle/nsis/my-app_0.1.0_x64-setup.exe  3.1 MB
Smoke test     window opened, no console window, main feature OK
```

## 9. Windows exe from a non-Windows host
- **Plain CLI:** cross-compilation works. On Linux `rustup target add x86_64-pc-windows-gnu`, point the MinGW-w64 linker in `.cargo/config.toml`, then `cargo build --release --target x86_64-pc-windows-gnu` — a genuine Windows binary. Crates linking native C libraries may resist; prefer pure-Rust dependencies.
- **Tauri:** bundling is **not** practically cross-compilable — WebView2 and the NSIS/MSI tooling require a Windows host. Build on Windows, or hand the user a GitHub Actions workflow on a `windows-latest` runner that builds and uploads the exe as an artifact. Say this up front instead of discovering it at packaging time.

## 10. Checklist
- [ ] §4 gates pass, outputs shown; §5 branch identified and only its deliverable claimed
- [ ] Tauri: UI **explicitly approved** before bundling
- [ ] `windows_subsystem` verified; `webviewInstallMode: embedBootstrapper` set
- [ ] Release build succeeded here (path, size, smoke test); anything unbuildable stated with the exact command
