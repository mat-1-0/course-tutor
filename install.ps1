# Installs course-tutor for Codex (user level). Add -Claude to also install for Claude Code.
param([switch]$Claude)
$ErrorActionPreference = "Stop"
$src = Join-Path $PSScriptRoot "course-tutor"
$targets = @(Join-Path $env:USERPROFILE ".agents\skills\course-tutor")
if ($Claude) { $targets += Join-Path $env:USERPROFILE ".claude\skills\course-tutor" }
foreach ($t in $targets) {
    if (Test-Path $t) { Remove-Item -Recurse -Force $t }
    New-Item -ItemType Directory -Force -Path (Split-Path $t -Parent) | Out-Null
    Copy-Item -Recurse $src $t
    Write-Host "course-tutor -> $t"
}
Write-Host "Done. Restart Codex, then try `$course-tutor."
