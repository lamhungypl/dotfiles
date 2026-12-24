# dotfiles

Terminal (zsh + powerlevel10k) and tmux setup for a new macOS or Ubuntu machine. Homebrew is optional.

## Terminal

**1. Prerequisites**

```bash
xcode-select --install                               # macOS: wait for it to finish
sudo apt install -y git curl zsh build-essential     # Ubuntu
```

**2. Clone** — keep the folder where it is afterwards; `~/.p10k.zsh` and `~/.local/bin` point into it.

```bash
git clone https://github.com/lamhungypl/dotfiles.git ~/dotfiles
cd ~/dotfiles
```

**3. oh-my-zsh and nvm** (`zshrc` needs both)

```bash
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | PROFILE=/dev/null bash
```

**4. CLI tools, zsh theme and plugins**

```bash
bash install_tools.sh
```

Installs neovim, ripgrep, zoxide and fzf with Homebrew, or from GitHub releases into `~/.local/bin` when
Homebrew is missing (preview with `bin/install-cli-tools -n`).

**5. Scripts, font and prompt**

```bash
bash install_bin.sh             # link bin/ into ~/.local/bin
bash bin/install-fonts          # MesloLGS NF
bash p10k/install.sh rainbow    # drop "rainbow" for the classic colours
```

**6. zshrc** — after step 3, because the oh-my-zsh installer writes its own `~/.zshrc`.

```bash
[ -f ~/.zshrc ] && cp ~/.zshrc ~/.zshrc.bak
cp zshrc ~/.zshrc
chsh -s "$(command -v zsh)"     # Ubuntu only; macOS already uses zsh
exec zsh
```

Then set the terminal app's font to **MesloLGS NF**.

## tmux

**1. Install tmux**

```bash
brew install tmux
```

Without Homebrew, use the [official prebuilt binary](https://github.com/tmux/tmux-builds/releases):

```bash
VERSION=3.8a
PLATFORM=macos-arm64    # or macos-x86_64, linux-arm64, linux-x86_64
mkdir -p ~/.local/bin
curl -fsSL "https://github.com/tmux/tmux-builds/releases/download/v$VERSION/tmux-$VERSION-$PLATFORM.tar.gz" |
  tar -xz -C ~/.local/bin tmux
```

**2. Copy the config**

```bash
mkdir -p ~/.config/tmux
cp .config/tmux/*.conf ~/.config/tmux/
tmux
```

The prefix is **`C-t`**, not `C-b`. After editing the config, copy it again and press `prefix r` to reload.
The `prefix g` popup needs [lazygit](https://github.com/jesseduffield/lazygit).
All keys and the `ide` layout: [.config/tmux/README.md](.config/tmux/README.md).

**3. Optional: keep sessions alive when the terminal app is killed**

```bash
tmux-daemon install     # also: status, uninstall
```
