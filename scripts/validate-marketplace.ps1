param(
  [string]$Root = (Resolve-Path "$PSScriptRoot\..").Path
)

$ErrorActionPreference = "Stop"

function Read-Json($Path) {
  if (-not (Test-Path -LiteralPath $Path)) {
    throw "Missing required file: $Path"
  }

  Get-Content -LiteralPath $Path -Raw | ConvertFrom-Json
}

$codexMarketplacePath = Join-Path $Root ".agents\plugins\marketplace.json"
$claudeMarketplacePath = Join-Path $Root ".claude-plugin\marketplace.json"
$pluginRoot = Join-Path $Root "plugins\agent-marketplace-starter"
$codexPluginPath = Join-Path $pluginRoot ".codex-plugin\plugin.json"
$claudePluginPath = Join-Path $pluginRoot ".claude-plugin\plugin.json"
$skillPath = Join-Path $pluginRoot "skills\plugin-publisher\SKILL.md"

$codexMarketplace = Read-Json $codexMarketplacePath
$claudeMarketplace = Read-Json $claudeMarketplacePath
$codexPlugin = Read-Json $codexPluginPath
$claudePlugin = Read-Json $claudePluginPath

if ($codexMarketplace.plugins[0].source.path -ne "./plugins/agent-marketplace-starter") {
  throw "Codex marketplace source.path is not repo-relative."
}

if ($claudeMarketplace.plugins[0].source -ne "./plugins/agent-marketplace-starter") {
  throw "Claude marketplace source is not repo-relative."
}

if ($codexPlugin.name -ne "agent-marketplace-starter") {
  throw "Codex plugin name does not match folder name."
}

if ($claudePlugin.name -ne "agent-marketplace-starter") {
  throw "Claude plugin name does not match folder name."
}

if (-not (Test-Path -LiteralPath $skillPath)) {
  throw "Missing sample skill: $skillPath"
}

Write-Host "Marketplace scaffold looks valid."
