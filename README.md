# dotfiles

Portable terminal setup: **WezTerm + tmux**, identical on every machine.

- `wezterm.lua` — WezTerm config (Windows side). Branches on hostname so each
  machine launches the right startup shell.
- `tmux.conf` — tmux config (lives wherever tmux runs: WSL / MSYS2 / Linux).
- `install.ps1` / `install.sh` — symlink the configs into place.

## Keybindings (tmux)

Prefix is **`Ctrl+a`** (not the default `Ctrl+b`).

| Action | Keys |
|---|---|
| Split vertical (side by side) | `Ctrl+a` `\|` |
| Split horizontal (stacked) | `Ctrl+a` `-` |
| New window | `Ctrl+a` `c` |
| Move panes | `Ctrl+a` `h/j/k/l` **or** arrow keys |
| Resize panes | `Ctrl+a` `H/J/K/L` |
| Zoom pane | `Ctrl+a` `z` |
| Detach | `Ctrl+a` `d` |
| Copy mode | `Ctrl+a` `Enter` (vi keys: `v` select, `y` yank) |
| Reload config | `Ctrl+a` `r` |

WezTerm: `Ctrl+Shift+E` launcher · `Ctrl+Shift+P` command palette · `Ctrl+Shift+R` reload config.

## Setup per machine

First, find the hostname and add a line to the `progs` table in `wezterm.lua`:
- PowerShell: `echo $env:COMPUTERNAME` (lowercase it in the config).

### Personal / work PC WITH WSL

```powershell
# Windows side (WezTerm):
git clone https://github.com/takeovernat/dotfiles "$env:USERPROFILE\dotfiles"
cd "$env:USERPROFILE\dotfiles"
.\install.ps1
```
```bash
# Then inside WSL (tmux) — point at the same clone on the Windows drive:
cd /mnt/c/Users/<you>/dotfiles
./install.sh
```

### Work PC WITHOUT WSL (tmux via MSYS2 / Git-Bash)

1. Install tmux there (e.g. MSYS2: `pacman -S tmux`).
2. In `wezterm.lua`, add a `native_tmux('C:\\msys64\\usr\\bin\\bash.exe')` entry
   for that hostname (adjust the bash path).
```powershell
git clone https://github.com/takeovernat/dotfiles "$env:USERPROFILE\dotfiles"
cd "$env:USERPROFILE\dotfiles"; .\install.ps1
```
```bash
# In that bash environment:
cd ~/dotfiles   # or the cloned path
./install.sh
```

## Updating everywhere

```bash
cd <dotfiles>; git pull
```
Symlinked configs update instantly. If `install.ps1` had to **copy** (no admin /
Developer Mode), re-run `.\install.ps1` after pulling.
