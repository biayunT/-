param(
  [string]$Name = "default",
  [string]$ForkRoot = "D:\Developer\browser-harness-fork",
  [string]$WorkspaceRoot = "$HOME\browser-harness-workspace"
)

. "$PSScriptRoot\env.ps1" -Name $Name -ForkRoot $ForkRoot -WorkspaceRoot $WorkspaceRoot

browser-harness --reload
