param(
    [Parameter(Mandatory = $true)][string]$ProjectRoot,
    [string]$OutDir = ""
)

$ErrorActionPreference = "Stop"

$root = (Resolve-Path $ProjectRoot).Path
$name = Split-Path $root -Leaf
if (-not $OutDir) { $OutDir = $root }

$report = Join-Path $root "REVIEW-REPORT.md"
if (-not (Test-Path $report)) {
    Write-Host "WARNING: REVIEW-REPORT.md not found in project root. Write it BEFORE packaging (see SKILL.md step 1)."
}

$stamp = Get-Date -Format "yyyyMMdd-HHmm"
$zip = Join-Path $OutDir "$name-review-$stamp.zip"
$stage = Join-Path $env:TEMP "review-stage-$name"

if (Test-Path $stage) { Remove-Item $stage -Recurse -Force }
New-Item -ItemType Directory -Path $stage | Out-Null

# Copy source tree, excluding dependency/build/binary bulk.
robocopy $root $stage /E `
    /XD node_modules target .git dist build out .next bin obj shots `
    /XF *.exe *.msi *.pdb *.dll *.zip *.7z *.rar | Out-Null

if (Test-Path $zip) { Remove-Item $zip -Force }
Compress-Archive -Path "$stage\*" -DestinationPath $zip -Force

$size = (Get-Item $zip).Length
Write-Host "REVIEW_PACKAGE=$zip"
Write-Host ("SIZE_MB={0:N2}" -f ($size / 1MB))
if ($size -gt 20MB) {
    Write-Host "WARNING: package is over 20 MB - check for un-excluded large directories before delivering."
}

Remove-Item $stage -Recurse -Force
