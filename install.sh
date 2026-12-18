#!/bin/zsh

echo "Installing brew..."
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
brew analytics off

### Terminal
echo "Installing terminal things (kitty nvim, starship, etc)"
brew install --cask ghostty
brew install --cask neodisk
brew install fortune #fortune cookies
brew install gh #github
brew install hugo #static sites
brew install uv #python 
brew install starship #command line theming
brew install zsh-autosuggestions
brew install zsh-fast-syntax-highlighting
brew install zoxide #cd replacement
brew install eza #ls replacement
brew install fzf # super fast fuzzy finder
brew install zoxide #fuzzy cd
brew install lazygit #cli for git
brew install pandoc #document conversion

### Apps
echo "Installing apps..."
brew install --cask spotify
brew install --cask obsidian
brew install --cask visual-studio-code
brew install --cask zed
echo "zotero-mcp-server needs to be added... use uv. idk what the command is find it later"

### Fonts
echo "Installing fonts..."
brew install --cask sf-symbols
brew install --cask font-jetbrains-mono-nerd-font

echo "Symlinking config files..."
ln -s ~/.dotfiles/.zshrc ~/.zshrc
ln -s ~/.dotfiles/ghostty/config "~/Library/Application\ Support/com.mitchellh.ghostty/config"

echo "Done!"
