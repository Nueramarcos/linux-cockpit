# Starship prompt
if command -v starship >/dev/null; then
  eval "$(starship init zsh)"
fi

# Welcome — once per terminal tab
if [[ -z "$COCKPIT_MOTD_SHOWN" ]]; then
  export COCKPIT_MOTD_SHOWN=1
  [[ -x "$HOME/bin/motd" ]] && "$HOME/bin/motd"
fi