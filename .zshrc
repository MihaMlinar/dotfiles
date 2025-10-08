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

source /home/mihamlinar/repos/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /home/mihamlinar/repos/zsh-autosuggestions/zsh-autosuggestions.zsh
