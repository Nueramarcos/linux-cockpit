# PATH — user tools first
export PATH="$HOME/.local/bin:$HOME/bin:/snap/bin:$HOME/.grok/bin:$PATH"

# Truecolor + inspiration-friendly terminal
export COLORTERM=truecolor
export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"

# History — remember everything useful
HISTFILE=~/.zsh_history
HISTSIZE=50000
SAVEHIST=50000
setopt EXTENDED_HISTORY INC_APPEND_HISTORY SHARE_HISTORY HIST_IGNORE_ALL_DUPS

# Secrets (optional, mode 600)
[[ -f "$HOME/.config/cockpit/secrets.env" ]] && source "$HOME/.config/cockpit/secrets.env"