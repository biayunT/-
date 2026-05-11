param(
  [string]$Name = "default",
  [string]$ForkRoot = "D:\Developer\browser-harness-fork",
  [string]$WorkspaceRoot = "$HOME\browser-harness-workspace",
  [switch]$EnableDomainSkills
)

. "$PSScriptRoot\env.ps1" -Name $Name -ForkRoot $ForkRoot -WorkspaceRoot $WorkspaceRoot -EnableDomainSkills:$EnableDomainSkills

$paths = @(
  $env:BH_AGENT_WORKSPACE,
  (Join-Path $env:BH_AGENT_WORKSPACE "domain-skills"),
  (Join-Path $env:BH_AGENT_WORKSPACE "playbooks"),
  (Join-Path $env:BH_AGENT_WORKSPACE "artifacts")
)

foreach ($path in $paths) {
  if (-not (Test-Path $path)) {
    New-Item -ItemType Directory -Force -Path $path | Out-Null
  }
}

Write-Host "Environment prepared for browser-harness."
Write-Host "Fork root: $env:BH_FORK_ROOT"
Write-Host "Workspace: $env:BH_AGENT_WORKSPACE"
Write-Host "Task name: $env:BU_NAME"
