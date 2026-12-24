# Dotfiles

Personal dotfiles repo. Contains shell config, editor settings, and Claude Code configuration.

## Structure
- `zshrc`, `gitconfig`, `.ideavimrc` — Shell & editor config
- `dotAgents/` — Claude Code skills, hooks, and config (symlinked into `~/.claude/`)
- `Install.sh`, `install_tools.sh` — Bootstrap scripts
- `p10k/` — powerlevel10k prompt config split in two: `base.zsh` (shared layout, classic colours) + `rainbow.zsh` (colour-only overrides, sourced after base). `p10k/install.sh [rainbow]` writes a `~/.p10k.zsh` stub that sources them; `p10k configure` rewrites `base.zsh`
- `bin/` — Portable CLI scripts (bash + base OS tools only; must work on macOS and Ubuntu without Homebrew). `install_bin.sh` symlinks them into `~/.local/bin`
  - `sysreport` — compact CPU/memory/disk/power/top-process report (`-w` watch, `-n N` list size)
  - `tmux-daemon` — run the tmux server as a launchd agent / systemd user service so it survives the terminal app being force-quit or OOM-killed (`install`, `status`, `uninstall`)
  - `install-fonts` — install MesloLGS NF (powerlevel10k font) into `~/Library/Fonts` (macOS) or `~/.local/share/fonts` (Linux); curl only, same files on Intel/Apple Silicon/Ubuntu
  - `install-cli-tools` — install neovim, ripgrep, zoxide, fzf from their latest GitHub releases into `~/.local/bin` (sha256-checked, no sudo; `-n` dry run, `-f` reinstall/upgrade). `install_tools.sh` uses it when Homebrew is missing
  - `clamshell-awake` — keep a MacBook awake with the lid closed on AC only (root LaunchDaemon flips `pmset disablesleep` with the power source; macOS only; `on`, `off`, `status`; `on`/`off` need sudo)

## dotAgents Setup
Run `dotAgents/setup.sh` to symlink skills, hooks, and config into `~/.claude/`.
Copy `dotAgents/.env.example` to `dotAgents/.env.local` and fill in credentials.
