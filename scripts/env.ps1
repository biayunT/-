param(
  [string]$Name = "default",
  [string]$ForkRoot = "D:\Developer\browser-harness-fork",
  [string]$WorkspaceRoot = "$HOME\browser-harness-workspace",
  [switch]$EnableDomainSkills
)

$resolvedForkRoot = [System.IO.Path]::GetFullPath($ForkRoot)
$resolvedWorkspaceRoot = [System.IO.Path]::GetFullPath($ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($WorkspaceRoot))

$env:BH_FORK_ROOT = $resolvedForkRoot
$env:BH_AGENT_WORKSPACE = $resolvedWorkspaceRoot
$env:BU_NAME = $Name

if ($EnableDomainSkills) {
  $env:BH_DOMAIN_SKILLS = "1"
} else {
  Remove-Item Env:BH_DOMAIN_SKILLS -ErrorAction SilentlyContinue
}

Write-Host "BH_FORK_ROOT=$env:BH_FORK_ROOT"
Write-Host "BH_AGENT_WORKSPACE=$env:BH_AGENT_WORKSPACE"
Write-Host "BU_NAME=$env:BU_NAME"
if ($env:BH_DOMAIN_SKILLS) {
  Write-Host "BH_DOMAIN_SKILLS=$env:BH_DOMAIN_SKILLS"
}
