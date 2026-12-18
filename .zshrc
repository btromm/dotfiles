# mycelial ~~~

# Aliases
alias g="git clone"
alias gc="git commit -m"
alias ga="git add"
alias gp="git push"
alias gpu="git pull"
alias ls="eza --git -a -s modified -r"
if [[ -o interactive ]]; then
    alias cd="z"
fi
alias f="fortune"

export STARSHIP_CONFIG=~/.dotfiles/starship/starship.toml
eval "$(starship init zsh)"

# ZSH UTILS
source /opt/homebrew/opt/zsh-fast-syntax-highlighting/share/zsh-fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
eval "$(zoxide init zsh)"
unset ZSH_AUTOSUGGEST_USE_ASYNC 
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=#928374,bold,underline"

autoload -Uz compinit && compinit
eval "$(uv generate-shell-completion zsh)"
eval "$(uvx --generate-shell-completion zsh)"

uvnew() {
  uv init --no-package "$@" || return
  # if a project name was given, move into the new folder
  [ -n "$1" ] && [ -d "$1" ] && cd "$1"
  uv add -r ~/.dotfiles/uv_defaults.txt
}
