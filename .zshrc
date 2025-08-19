export EDITOR=nvim
export VISUAL=nvim

autoload -Uz compinit
compinit

setopt AUTO_CD
setopt interactivecomments

set -o vi
bindkey -M viins 'jk' vi-cmd-mode

autoload -z edit-command-line
zle -N edit-command-line
bindkey -M vicmd m edit-command-line

[[ -d /opt/homebrew/share/zsh/site-functions ]] && fpath+=(/opt/homebrew/share/zsh/site-functions)

### Added by Zinit's installer
if [[ ! -f $HOME/.local/share/zinit/zinit.git/zinit.zsh ]]; then
    print -P "%F{33} %F{220}Installing %F{33}ZDHARMA-CONTINUUM%F{220} Initiative Plugin Manager (%F{33}zdharma-continuum/zinit%F{220})…%f"
    command mkdir -p "$HOME/.local/share/zinit" && command chmod g-rwX "$HOME/.local/share/zinit"
    command git clone https://github.com/zdharma-continuum/zinit "$HOME/.local/share/zinit/zinit.git" && \
        print -P "%F{33} %F{34}Installation successful.%f%b" || \
        print -P "%F{160} The clone has failed.%f%b"
fi

source "$HOME/.local/share/zinit/zinit.git/zinit.zsh"
autoload -Uz _zinit
(( ${+_comps} )) && _comps[zinit]=_zinit

# Load a few important annexes, without Turbo
# (this is currently required for annexes)
zinit light-mode for \
    zdharma-continuum/zinit-annex-as-monitor \
    zdharma-continuum/zinit-annex-bin-gem-node \
    zdharma-continuum/zinit-annex-patch-dl \
    zdharma-continuum/zinit-annex-rust

### End of Zinit's installer chunk

# zinit ice depth=1
# zinit light jeffreytse/zsh-vi-mode
# ZVM_VI_INSERT_ESCAPE_BINDKEY=jk

zinit ice compile'(pure|async).zsh' pick'async.zsh' src'pure.zsh'
zinit light sindresorhus/pure
zstyle :prompt:pure:prompt:success color yellow

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

zinit light zsh-users/zsh-autosuggestions
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#5c6773'
bindkey '^f' autosuggest-accept

zinit light zsh-users/zsh-syntax-highlighting
ZSH_HIGHLIGHT_STYLES[comment]='fg=#5c6773'

alias ls='eza'
alias l='eza -lah'
alias yd='pwd | tr -d "\n" | pbcopy'
alias icl='"/Users/mooshiang/Library/Mobile Documents/com~apple~icloud~applecorporate/Documents/Documents"'
