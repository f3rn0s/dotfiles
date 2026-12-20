# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
export PATH=$PATH:~/.local/bin
export PATH=$PATH:~/Android/Sdk/platform-tools

export _JAVA_AWT_WM_NONREPARENTING=1
export DOTNET_CLI_TELEMETRY_OPTOUT=1
export GPG_TTY=$(tty)

HISTFILE=~/.zsh_history
HISTSIZE=10000000
SAVEHIST=10000000
setopt appendhistory
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY

bindkey -e

HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_FOUND=none
HISTORY_SUBSTRING_SEARCH_HIGHLIGHT_NOT_FOUND=none

zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|=*' 'l:|=* r:|=*'

bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^[[3~' delete-char

bindkey "^[[1;5C" forward-word
bindkey "^[[1;5D" backward-word

# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
export TERM=xterm
source $HOME/.cargo/env
export EDITOR=nvim

alias vim='nvim'
alias sxiv='nsxiv'
alias ls='ls -N --color=tty'
alias exegol='sudo -E /home/f3rn0s/.local/bin/exegol'
alias tailscaledns="tailscale status | awk -F' ' '{print \$2\".turtle-vibe.ts.net\"}'"

FZF_CTRL_T_COMMAND='fd --type f --hidden --exclude .git --exclude .cache'
FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'

autoload -U colors && colors
setopt prompt_subst

# fpath must be set before compinit
fpath+=(${ZDOTDIR:-~}/.cache/antidote/github.com/zsh-users/zsh-completions/src)

autoload -Uz compinit && compinit -C

source ${ZDOTDIR:-~}/.antidote/antidote.zsh
antidote load

source $HOME/.zsh/classyTouch.zsh-theme

ip() {
    if [ ! -n "$1" ]; then
        command ip -c -br a
    else
        command ip -c $@
    fi
}

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

autoload colors && colors
typeset -Ag bright_color fg_bright_bold

[ -f /usr/bin/mise ] && eval "$(/usr/bin/mise activate zsh)"
[ -f /usr/bin/atuin ] && eval "$(atuin init zsh --disable-up-arrow)"

# Pi
export PATH="$HOME/.local/bin:$PATH"
alias osmocom_fft='QT_QPA_PLATFORM=xcb osmocom_fft'
