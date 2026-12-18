<#
.SYNOPSIS
  token-tasarrufu skill'ini Claude Code (ve istege bagli Codex) skills klasorune kurar.

.EXAMPLE
  .\Kurulum.ps1
  .\Kurulum.ps1 -Codex
#>
param(
  [switch]$Codex,
  [string]$ClaudeSkills = (Join-Path $env:USERPROFILE ".claude\skills"),
  [string]$CodexSkills  = (Join-Path $env:USERPROFILE ".codex\skills")
)

$ErrorActionPreference = "Stop"
$kaynak = Join-Path $PSScriptRoot "skill\token-tasarrufu"
if (-not (Test-Path $kaynak)) { throw "Skill kaynagi bulunamadi: $kaynak" }

function Kopyala([string]$hedefKok) {
  $hedef = Join-Path $hedefKok "token-tasarrufu"
  New-Item -ItemType Directory -Force -Path $hedef | Out-Null
  Copy-Item -Path (Join-Path $kaynak "*") -Destination $hedef -Recurse -Force
  Write-Output "Kuruldu: $hedef"
}

Kopyala $ClaudeSkills
if ($Codex) { Kopyala $CodexSkills }

Write-Output "Bitti. Yeni oturumda 'token tasarrufu' veya 'kisa cevap' diyerek deneyebilirsin."
