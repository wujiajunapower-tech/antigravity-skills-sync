param(
    [ValidateSet("copy", "symlink")]
    [string]$Mode = "copy"
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$SrcDir = Join-Path $ScriptDir "skills"
$DestDir = Join-Path $env:USERPROFILE ".agents\skills"

if (-not (Test-Path $SrcDir)) {
    throw "找不到 skills 目录: $SrcDir"
}

New-Item -ItemType Directory -Path $DestDir -Force | Out-Null

Write-Host "正在安装 Antigravity Skills 到: $DestDir (模式: $Mode)"
Get-ChildItem $SrcDir -Directory | ForEach-Object {
    $Target = Join-Path $DestDir $_.Name
    if (Test-Path $Target) {
        Remove-Item $Target -Recurse -Force
    }
    if ($Mode -eq "symlink") {
        New-Item -ItemType SymbolicLink -Path $Target -Target $_.FullName | Out-Null
        Write-Host "  [symlink] $($_.Name) -> $($_.FullName)"
    } else {
        Copy-Item -Path $_.FullName -Destination $Target -Recurse -Force
        Write-Host "  [copied]  $($_.Name)"
    }
}

Write-Host ""
Write-Host "完成！请重启 Antigravity（或新开对话）以加载 Skills。"
