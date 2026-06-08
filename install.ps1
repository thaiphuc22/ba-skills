<#
.SYNOPSIS
  Cài bộ BA Skills vào thư mục .claude/skills của một dự án Claude Code.
.PARAMETER Target
  Thư mục gốc của dự án đích. Mặc định: thư mục hiện tại.
.EXAMPLE
  .\install.ps1
  .\install.ps1 -Target "C:\path\to\project"
#>
param(
  [string]$Target = (Get-Location).Path
)

$ErrorActionPreference = "Stop"
$srcSkills = Join-Path $PSScriptRoot "skills"

if (-not (Test-Path $srcSkills)) {
  Write-Error "Khong tim thay folder skills/ canh install.ps1. Hay chay tu trong repo ba-skills."
  exit 1
}

$destSkills = Join-Path $Target ".claude\skills"
New-Item -ItemType Directory -Force -Path $destSkills | Out-Null

Write-Host "Cai BA Skills vao: $destSkills" -ForegroundColor Cyan
$count = 0
Get-ChildItem $srcSkills -Directory | ForEach-Object {
  Copy-Item -Recurse -Force $_.FullName (Join-Path $destSkills $_.Name)
  Write-Host "  + $($_.Name)" -ForegroundColor Green
  $count++
}

Write-Host "Xong. Da cai $count skill." -ForegroundColor Cyan
Write-Host "Mo du an bang Claude Code va goi: 'viet BRD', 'review SRS', 'tu van BA'..." -ForegroundColor DarkGray
