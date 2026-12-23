# 公司 Skill 分配

按岗位分配，不跟人走。原则：宁缺毋滥，给多了 bot 会变慢、变贵、互相打架。

安装方式：随附 42 个 skill 加本仓库生成的 `soys-ui-style`，共 43 个，原文件保存在本仓库 `skills/<name>/SKILL.md`（及随附资源），并按分配表复制到本机 `C:\Users\soys\.orca\bots\<folder>\skills\<name>\`；Orca 启动对应 agent 时从该目录读取。修改本仓库 `skills/` 后需同步复制回 bot 文件夹才生效。

## 分配表

| Bot | Skill 列表 | 一句话理由 |
|---|---|---|
| soys-prime-小助理 | （无） | 秘书只负责转达和汇总，不给技术 skill，不亲自下场干活。 |
| 项目经理·秦知微 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 产品经理·林知遥 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 架构师·许景琛 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 后端工程师·程砚秋 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 运维与发布·江晚宁 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 技术写手·白芷宁 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| 自动化助理 | `ponytail`、`systematic-debugging` | 全员标配，先按后续需求再加。 |
| UI视觉设计·苏晚晴 | `ponytail`、`systematic-debugging`、`soys-ui-style`、`frontend-design`、`design-taste-frontend`、`material-design-3-ui` | UI 三人组：核心是老板的 UI 风格，再配前端设计与质感规范。 |
| UI实现落地·沈清禾 | `ponytail`、`systematic-debugging`、`soys-ui-style`、`frontend-design`、`design-taste-frontend`、`material-design-3-ui` | UI 三人组：把视觉规范真正落到代码里。 |
| UI交互验收·顾明岚 | `ponytail`、`systematic-debugging`、`soys-ui-style`、`frontend-design`、`design-taste-frontend`、`material-design-3-ui` | UI 三人组：按同一套风格与交互标准验收。 |
| 前端工程师·叶知秋 | `ponytail`、`systematic-debugging`、`soys-ui-style`、`frontend-design`、`design-taste-frontend`、`material-design-3-ui` | 前端实现：网页视觉与老板风格必须一致。 |
| 前端工程师·唐听澜 | `ponytail`、`systematic-debugging`、`soys-ui-style`、`frontend-design`、`design-taste-frontend`、`material-design-3-ui` | 前端实现：网页视觉与老板风格必须一致。 |
| 安卓工程师·林亦舟 | `ponytail`、`systematic-debugging` + 21 个安卓相关 skill（见下） | 安卓相关全部给他，其他人不给。 |
| Windows客户端·温知夏 | `ponytail`、`systematic-debugging`、`rust-desktop-exe` | 负责 .exe 交付；该 skill 含 UI 审批门：未经老板批准不许打包。 |
| 测试工程师·宋知微 | `ponytail`、`systematic-debugging`、`review-handoff` | 审查包规范，便于交付逐条验收。 |
| 验收员·陆清芷 | `ponytail`、`systematic-debugging`、`review-handoff` | 审查包规范，便于按清单逐条验收。 |

### 林亦舟的安卓 skill 清单（21 个）

`adaptive`、`agp-9-upgrade`、`android-cli`、`android-native-dev`、`android-profiler`、`android-termux-apk-build`、`anr-audit-and-fix`、`camerax`、`edge-to-edge`、`glance-appwidget-updates-and-memory`、`glance-canonical-layouts`、`jetpack-compose-performance`、`litert-lm`、`litert-runtime`、`media3-cast-integration`、`ml-kit-genai-prompt-api`、`mlkit-agent-api`、`navigation-3`、`navigation-event`、`r8-analyzer`、`testing-setup`。

## 全员标配

- `ponytail`：最小完整改动，治过度设计与冗余。
- `systematic-debugging`：先找根因再修，治乱修 bug。

`soys-prime-小助理` 按老板要求一个 skill 都不给；其余 16 个 bot 均有全员标配两个。

## 命名对照（老板口头名 → 实际文件名）

- Ponytail → `ponytail`
- Systematic Debugging → `systematic-debugging`
- soys-ui-style → `soys-ui-style`（随附包缺失，按老板 UI 习惯在仓库中生成）
- Frontend Design → `frontend-design`
- Design Taste → `design-taste-frontend`
- material-design-3-ui → `material-design-3-ui`
- android-native-dev 等安卓相关 → 见上表 21 个
- rust-desktop-exe → `rust-desktop-exe`
- review-handoff → `review-handoff`

## 未被分配的 skill（14 个，按宁缺毋滥暂不启用）

- `chrome-extension-dev`、`office-pptx`：当前岗位没有对应常规需求。
- `ponytail-audit`、`ponytail-debt`、`ponytail-gain`、`ponytail-help`、`ponytail-review`：`ponytail` 的附加子命令，需要时再按需补。
- `tauri`、`tauri-build`、`tauri-config`、`tauri-ipc`、`tauri-scaffold`、`tauri-security`、`tauri-setup`：Windows 客户端已用 `rust-desktop-exe` 覆盖 .exe 交付，Tauri 子技能暂不重复给。

## 随附包清点

`skills-user-42-20261220.zip` 共 **42 个 skill**（每个含 `SKILL.md`）。除 `soys-ui-style` 缺失并由本仓库生成外，老板点名的其余 skill 均存在；加上生成的 `soys-ui-style`，本仓库 `skills/` 共 **43 个 skill**。

`design-taste-frontend` 随附的 `assets/` 演示素材约 33MB，仅用于该 skill 的示例展示，未随分配复制，仓库中只保留 `SKILL.md` 与 `references/`。
