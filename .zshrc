# Enable vi mode
bindkey -v 


# Enable prompts
autoload -Uz promptinit && promptinit 
prompt walters

# Key bindings
key[Control-Left]="${terminfo[kLFT5]}"
key[Control-Right]="${terminfo[kRIT5]}"

[[ -n "${key[Control-Left]}"  ]] && bindkey -- "${key[Control-Left]}"  backward-word
[[ -n "${key[Control-Right]}" ]] && bindkey -- "${key[Control-Right]}" forward-word

# Completion system - conf

# Init zsh's completion system - tab completion
zstyle ':completion:*' completer _complete _ignored _correct _approximate

# Case-insensitive completion
zstyle ':completion:*' matcher-list '+' '' 'm:{[:lower:]}={[:upper:]}'

# Specify where are completion settings 
zstyle :compinstall filename '~/.zshrc'

# Interactive completion conf tool
# autoload -Uz compinstall && compinstall

autoload -Uz compinit
compinit

# Smarter cd command
# Must be added after compinit is called
# Required for tool initialization
eval "$(zoxide init --cmd j zsh)"

# $NVIM_DIR should be defined in .zshenv
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion" # Add tab completion

source /home/mihamlinar/repos/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /home/mihamlinar/repos/zsh-autosuggestions/zsh-autosuggestions.zsh

# command-line fuzzy finder
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh
