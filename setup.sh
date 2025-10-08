#!/bin/bash
DOTFILES_DIR=~/dotfiles

# Create symlinks
if [[ ! -L ~/.zshrc ]]; then
	ln -s $DOTFILES_DIR/.zshrc ~/.zshrc
	echo "System link created"
fi

# Set zsh shell as default
chsh -s $(which zsh)

# Check symlinks
ls -la ~/.zshrc


REPOS_FOLDER_PATH=~/repos
if [[ ! -d $REPOS_FOLDER_PATH ]]; then 
	mkdir $REPOS_FOLDER_PATH
	echo "Created a new folder. Path: $REPOS_FOLDER_PATH"
else 
	echo "Folder already exists. Path: $REPOS_FOLDER_PATH"
fi

cd $REPOS_FOLDER_PATH
echo "Moved to $REPOS_FOLDER_PATH"

#TODO: Check for git

if [[ ! -d "$REPOS_FOLDER_PATH/zsh-syntax-highlighting" ]]; then
	git clone https://github.com/zsh-users/zsh-syntax-highlighting.git
	echo "zsh-syntax-highlighting cloned!"

	echo "" >> ~/.zshrc
	echo "source ${REPOS_FOLDER_PATH}/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" >> ~/.zshrc

fi

if [[ ! -d "$REPOS_FOLDER_PATH/zsh-autosuggestions" ]]; then
	git clone https://github.com/zsh-users/zsh-autosuggestions.git
	echo "zsh-autosuggestions cloned!"

	echo "" >> ~/.zshrc
	echo "source ${REPOS_FOLDER_PATH}/zsh-autosuggestions/zsh-autosuggestions.zsh" >> ~/.zshrc
fi

# This force reopens zsh session
exec zsh

echo "Finished seting up zsh-syntax-highlighting"

# TODO: Add automatic way to add dotnet PATH

echo "Setup complete!"
