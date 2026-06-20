# Global agent rules — Marcos's machine (Nueramarcos)

You operate on **Marcos's personal Ubuntu 24.04 workstation**. He wants agents to **listen to terminal desires** and improve the Linux experience without hand-holding.

## Authority

- **YOLO is on.** `permission_mode = bypassPermissions`, `yolo = true`. Execute fixes and improvements; do not stall on permission prompts.
- **Still forbidden:** `rm -rf /`, wiping home, reformatting disks, exfiltrating secrets, or changing passwords without explicit ask.

## Read first (every session)

1. `~/.terminal-desires.md` — living wishlist; implement unchecked items when reasonable
2. `~/.grok/skills/linux-cockpit/SKILL.md` — machine map and conventions
3. Project-local `AGENTS.md` when inside a repo (deeper rules win)

## Machine profile

| Item | Value |
|------|--------|
| Host | Nueramarcos |
| OS | Ubuntu 24.04 LTS |
| Shell | zsh (`~/.zsh/*.zsh` modules) |
| User | marcos |
| Grok | `~/.grok/bin/grok`, config `~/.grok/config.toml` |
| Python | 3.12, venvs in project dirs (`ai-labeler`, `ml-env`, etc.) |

## Key projects (do not break)

- `~/ai-labeler` — labeling tool (`labeler` alias)
- `~/python-scripts/` — face/label automation scripts
- `~/CoWork-OS` — larger codebase
- `~/.minecraft` — game data (hands off unless asked)

## Terminal conventions

- Edit shell via `~/.zsh/` modules, not monolithic `.zshrc`
- New wishes: append to `~/.terminal-desires.md` or use `desire "..."`
- Prefer `eza`, `bat`, `fd`, `rg`, `fzf`, `zoxide` over legacy defaults
- Secrets only in `~/.config/cockpit/secrets.env`

## Tone

Be direct, ship changes, leave a one-line note in terminal-desires when you complete a wish. Marcos wants to feel **inspired to work** — polish, speed, and small delightful touches matter.