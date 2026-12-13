#!/usr/bin/env bash

set -e

echo "==> Checking for Homebrew..."
if ! command -v brew &>/dev/null; then
  echo "==> Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add brew to PATH for the rest of this script (Apple Silicon)
  if [ -f /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
  fi
fi

echo "==> Installing Homebrew packages..."
brew bundle

echo "==> Installing Rex config and session picker..."
bash rex/install-rexessions.sh "$HOME/.config/rex"
stow --restow rex

echo "==> Symlinking dotfiles..."
stow --restow alacritty atuin btop ghostty git k9s lazygit nvim starship television tmux yazi zellij
stow --restow --target="$HOME" zsh bin

echo "==> Installing tmux plugins..."
if [ -d ~/.config/tmux/plugins/tpm ]; then
  ~/.config/tmux/plugins/tpm/bin/install_plugins
else
  git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
  ~/.config/tmux/plugins/tpm/bin/install_plugins
fi

echo "==> Installing Neovim plugins..."
nvim --headless "+Lazy! sync" +qa

echo "==> Done. Restart your shell to apply changes."
