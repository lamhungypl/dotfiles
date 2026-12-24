# cp zshrc $HOME/.zshrc
# cp .config/tmux $HOME/.config/tmux
# cp .config/nvim $HOME/.config/nvim

# omz reload

# Homebrew if present, otherwise straight from GitHub releases into ~/.local/bin
if command -v brew >/dev/null 2>&1; then
  brew install neovim ripgrep zoxide fzf
else
  bash "$(dirname "$0")/bin/install-cli-tools"
fi

git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k"

git clone https://github.com/zsh-users/zsh-history-substring-search ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-history-substring-search

git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-syntax-highlighting

git clone https://github.com/zsh-users/zsh-autosuggestions ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zsh-autosuggestions
