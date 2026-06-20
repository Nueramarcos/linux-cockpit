# Grok CLI
export PATH="$HOME/.grok/bin:$PATH"
fpath=("$HOME/.grok/completions/zsh" $fpath)

# Append a terminal desire — agents read ~/.terminal-desires.md
desire() {
  if [[ $# -eq 0 ]]; then
    echo "Usage: desire \"what you want the terminal/agents to do\""
    return 1
  fi
  local wish="$*"
  local file="$HOME/.terminal-desires.md"
  echo "- [ ] $wish" >> "$file"
  echo "✓ Recorded: $wish"
  echo "  → $file"
}

# Cockpit status
cockpit() {
  echo "╔══════════════════════════════════════╗"
  echo "║  LINUX COCKPIT — Nueramarcos         ║"
  echo "╚══════════════════════════════════════╝"
  echo ""
  echo "Desires:  ~/.terminal-desires.md"
  echo "Agents:   ~/.grok/AGENTS.md"
  echo "Grok:     $(command -v grok 2>/dev/null || echo 'not found')"
  echo ""
  echo "Tools:"
  for t in starship eza bat fzf zoxide rg fd grok; do
    printf "  %-10s %s\n" "$t" "$(command -v $t 2>/dev/null || echo '—')"
  done
  echo ""
  echo "Open desires:"
  grep -E '^- \[ \]' "$HOME/.terminal-desires.md" 2>/dev/null | head -8 || echo "  (none pending)"
}

export GROK_MEMORY=1

# Terminal agents (see ~/.config/cockpit/TOKEN-DESIGN.md)
alias t='t-do'
alias t?='t-ask'
alias tlong='t-long'
alias tjobs='t-long --status'

# Full TUI — avoid cwd=$HOME (watches entire home → inotify errors)
grok() {
  local dir="$PWD"
  if [[ "$dir" == "$HOME" ]]; then
    for d in "$HOME/ai-labeler" "$HOME/CoWork-OS" "$HOME/python-scripts"; do
      if [[ -d "$d" ]]; then
        echo "cockpit: starting grok in $d (not ~)"
        (cd "$d" && command grok "$@")
        return
      fi
    done
    echo "cockpit: warning — running grok from ~ may spam MaxFilesWatch errors"
  fi
  command grok "$@"
}

alias g='grok'