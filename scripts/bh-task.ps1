param(
  [Parameter(Mandatory = $true)]
  [string]$Code,
  [string]$Name = "default",
  [string]$ForkRoot = "D:\Developer\browser-harness-fork",
  [string]$WorkspaceRoot = "$HOME\browser-harness-workspace",
  [switch]$EnableDomainSkills
)

. "$PSScriptRoot\env.ps1" -Name $Name -ForkRoot $ForkRoot -WorkspaceRoot $WorkspaceRoot -EnableDomainSkills:$EnableDomainSkills

browser-harness -c $Code
