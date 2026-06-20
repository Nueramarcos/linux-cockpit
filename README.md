# Linux Cockpit

Modular zsh workstation config for Ubuntu. Terminal desires, fast tools, project aliases, and agent-friendly conventions.

Used on the [Nueramarcos](https://github.com/Nueramarcos) workstation.

## Install

```bash
git clone https://github.com/Nueramarcos/linux-cockpit.git
cd linux-cockpit

# zsh modules
mkdir -p ~/.zsh
cp zsh/*.zsh ~/.zsh/
cp templates/zshrc.example ~/.zshrc   # review first

# prompt + welcome
mkdir -p ~/.config
cp config/starship.toml ~/.config/starship.toml
cp bin/motd bin/desire-run bin/mount-all-ssd ~/bin/
chmod +x ~/bin/motd ~/bin/desire-run ~/bin/mount-all-ssd

# agent wishlist + rules
cp templates/terminal-desires.md ~/.terminal-desires.md
mkdir -p ~/.grok
cp templates/AGENTS.md ~/.grok/AGENTS.md

# secrets (never commit real keys)
mkdir -p ~/.config/cockpit
touch ~/.config/cockpit/secrets.env
chmod 600 ~/.config/cockpit/secrets.env
```

## Tools expected on PATH

Install to `~/.local/bin` when possible:

- starship, eza, bat, fzf, zoxide, fd, ripgrep

## Commands

| Command | What |
|---------|------|
| `desire "..."` | Append a wish agents will read |
| `cockpit` | Print tool status + open desires |
| `motd` | Welcome message on new shells |
| `desire-run` | Run first pending desire via t-do |

## Layout

```
~/.zshrc              # thin loader (see templates/zshrc.example)
~/.zsh/*.zsh          # modular config from this repo
~/.terminal-desires.md
~/.grok/AGENTS.md
~/.config/starship.toml
~/.config/cockpit/secrets.env
```

## Related repos

- [issue-agent](https://github.com/Nueramarcos/issue-agent) — autonomous GitHub fleet
- [yt-odyssey](https://github.com/Nueramarcos/yt-odyssey) — YouTube growth analyzer

## License

MIT