#!/bin/bash
DOTFILES_DIR=~/dotfiles

# Create symlinks
ln -s $DOTFILES_DIR/.zshrc ~/.zshrc

# Check symlinks
ls -la ~/.zshrc

echo "Dotfiles linked!"
