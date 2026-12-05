# Installs the course-tutor skills for Codex (user level). Add -Claude to also install for Claude Code.
param([switch]$Claude)
$ErrorActionPreference = "Stop"
foreach ($s in @("course-tutor", "course-tutor-exam-prep")) {
    $src = Join-Path $PSScriptRoot $s
    $targets = @(Join-Path $env:USERPROFILE ".agents\skills\$s")
    if ($Claude) { $targets += Join-Path $env:USERPROFILE ".claude\skills\$s" }
    foreach ($t in $targets) {
        if (Test-Path $t) { Remove-Item -Recurse -Force $t }
        New-Item -ItemType Directory -Force -Path (Split-Path $t -Parent) | Out-Null
        Copy-Item -Recurse $src $t
        Write-Host "$s -> $t"
    }
}
Write-Host "Done. Restart Codex, then try `$course-tutor or `$course-tutor-exam-prep."
