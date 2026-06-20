# Modern defaults
command -v eza >/dev/null && {
  alias ls='eza --icons --group-directories-first'
  alias ll='eza -la --icons --group-directories-first'
  alias la='eza -a --icons'
  alias lt='eza -T --icons'
}
command -v bat >/dev/null && alias cat='bat --paging=never'
command -v rg >/dev/null && alias grep='rg'
command -v fd >/dev/null && alias find='fd'

# fzf
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --info=inline'
export FZF_CTRL_T_OPTS='--preview "bat --color=always --line-range :500 {} 2>/dev/null || head -200 {}"'
export FZF_ALT_C_OPTS='--preview "eza -T --color=always --icons {} 2>/dev/null || tree -C {} 2>/dev/null | head -200"'

# zoxide — `z downloads` jumps to frecent dirs; keep normal `cd`
if command -v zoxide >/dev/null; then
  eval "$(zoxide init zsh)"
  alias j='z'
fi

# Quick navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ~='cd ~'

# Safety nets (agents can override with explicit rm)
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# System glance
alias ports='ss -tulpn'
alias mem='free -h'
alias disk='df -h'