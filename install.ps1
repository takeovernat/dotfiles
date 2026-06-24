# install.ps1 — link the WezTerm config into place on Windows.
# Run from the repo root:  .\install.ps1
$ErrorActionPreference = 'Stop'
$repo = $PSScriptRoot
$src  = Join-Path $repo 'wezterm.lua'
$dst  = Join-Path $env:USERPROFILE '.wezterm.lua'

# Back up an existing real file (not our symlink).
if ((Test-Path $dst) -and -not ((Get-Item $dst).LinkType)) {
  Copy-Item $dst "$dst.bak" -Force
  Write-Host "Backed up existing config to $dst.bak"
}

try {
  if (Test-Path $dst) { Remove-Item $dst -Force }
  New-Item -ItemType SymbolicLink -Path $dst -Target $src -ErrorAction Stop | Out-Null
  Write-Host "Symlinked $dst -> $src"
} catch {
  Copy-Item $src $dst -Force
  Write-Host "Symlink failed (need Developer Mode or admin); COPIED instead."
  Write-Host "Note: with a copy you must re-run install.ps1 after each 'git pull'."
}
Write-Host "Done. Restart WezTerm (or Ctrl+Shift+R) to apply."
