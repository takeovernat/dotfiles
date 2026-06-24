-- ~/.wezterm.lua — portable WezTerm config (same on every machine)
-- Per-machine startup differs (WSL vs native tmux), so we branch on hostname.
local wezterm = require 'wezterm'
local config = wezterm.config_builder()

-- Lowercased machine name. Check yours with: echo $env:COMPUTERNAME  (PowerShell)
local host = (wezterm.hostname() or ''):lower()

-- Attach to (or create) a tmux session named "main" inside a WSL distro.
local function wsl_tmux(distro)
  return {
    'wsl.exe', '-d', distro, '--cd', '~', '--',
    'bash', '-lc', 'tmux attach -t main || tmux new -s main',
  }
end

-- Launch a native (MSYS2 / Git-Bash) bash + tmux, for machines without WSL.
-- Point this at the bash.exe that has tmux installed.
local function native_tmux(bash_path)
  return { bash_path, '-lc', 'tmux attach -t main || tmux new -s main' }
end

-- One entry per machine. Add your work PCs here as you set them up.
local progs = {
  ['glomannat'] = wsl_tmux('Ubuntu'),                 -- personal PC (this one)
  -- ['work-pc-1'] = wsl_tmux('Ubuntu'),              -- work PC w/ WSL: copy this line
  -- ['work-pc-2'] = native_tmux('C:\\msys64\\usr\\bin\\bash.exe'), -- work PC w/o WSL
}

-- Fallback: if the hostname isn't listed, default to WSL Ubuntu + tmux.
config.default_prog = progs[host] or wsl_tmux('Ubuntu')

-- WSL Ubuntu domain available for the launcher/command-palette "spawn".
config.wsl_domains = {
  { name = 'WSL:Ubuntu', distribution = 'Ubuntu', default_cwd = '~' },
}

-- Launcher menu: Windows shells alongside the tmux default.
config.launch_menu = {
  { label = 'PowerShell', args = { 'powershell.exe', '-NoLogo' } },
  { label = 'cmd',        args = { 'cmd.exe' } },
  { label = 'WSL Ubuntu (no tmux)', args = { 'wsl.exe', '-d', 'Ubuntu', '--cd', '~' } },
}

config.keys = {
  -- Reliable launcher key (no default binding in this build).
  { key = 'E', mods = 'CTRL|SHIFT', action = wezterm.action.ShowLauncher },
}

-- Quality-of-life
config.font_size = 12.0
config.scrollback_lines = 10000
config.window_close_confirmation = 'NeverPrompt' -- tmux owns the session anyway

return config
