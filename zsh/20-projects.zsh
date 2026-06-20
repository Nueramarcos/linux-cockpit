# Marcos's project shortcuts — do not remove without asking

alias run_ultimate="python3 ~/python-scripts/ultimate_labeler.py"
alias run_ultraface="python3 ~/python-scripts/ultra_fast_face_system.py"
alias run_multiapi="python3 ~/python-scripts/ultra_fast_multi_api_face.py"
alias labeler='cd ~/ai-labeler && source venv/bin/activate && python labeler.py'

alias ail='cd ~/ai-labeler'
alias cowork='cd ~/CoWork-OS'
alias scripts='cd ~/python-scripts'
alias dl='cd ~/Downloads'
alias desk='cd ~/Desktop'

# YT Odyssey — channel analysis + growth predictions (Grok agents build, Odysseus-inspired)
alias yt-odyssey='python3 ~/yt-odyssey/yt_odyssey.py'
alias yt-predict='python3 ~/yt-odyssey/yt_odyssey.py'

# ATM10 (All the Mods 10) Minecraft — optimized instance access + backups
# Symlink also at ~/ATM10
alias atm='cd ~/ATM10'
alias atm-mc='cd ~/ATM10/minecraft'
alias atm-world='cd ~/ATM10/minecraft/saves/New\ World'
alias atm-logs='cd ~/ATM10/minecraft/logs && ls -1t | head -5'
atm-backup() {
  local ts=$(date +%Y%m%d-%H%M%S)
  local dst=~/backups/atm10-world-$ts
  mkdir -p "$dst"
  cp -a ~/ATM10/minecraft/saves/New\ World "$dst/New_World"
  echo "ATM10 New World backed up to $dst (use to restore if needed)"
  ls -lh "$dst"
}

# ATM10 crazy snappy launcher (gamescope + mangohud + gamemode + envs). After root tweaks + reboot.
# Usage: atm-snap   or   ~/bin/atm-snap
alias atm-snap='~/bin/atm-snap'
alias atm-go='~/bin/atm-snap'
alias atm-perf='echo "=== ATM10 SNAPPY STATUS ==="; echo "Launch: atm-snap (or atm-go)"; echo "Root script: sudo bash /tmp/atm-crazy-root.sh (installs mangohud/gamescope/corectrl + grub mitigations=off + sysctls swappiness10 + THP service + perf governor + earlyoom)"; echo "Instance: ~/ATM10 or atm"; echo "Memory: 16GB via Prism UI (MaxMemAlloc) + clean ZGC flags in JvmArgs (no -Xmx/-Xms = no warning)"; echo "Monitor: mangohud frametime graph (aim flat lines). Reboot after root script for kernel/grub. Run atm-verify too."; ~/bin/atm-verify 2>/dev/null || true'
# Quick verify after launch: watch -n1 'cat /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor | sort | uniq -c; echo "THP:"; cat /sys/kernel/mm/transparent_hugepage/enabled'

# Windows 11 — boots FIRST at power-on (native GPU). VM Win10 forgotten.
#   win11-dualboot / w11     status
#   win11-dualboot boot      reboot → Windows
#   win11-dualboot upgrade-physical  Win11 ISO on C: (replaces Win10)
alias w11='~/bin/win11-dualboot'
alias win11='~/bin/win11-dualboot'
alias dualboot='~/bin/win11-dualboot'

# Fortnite — Linux EAC blocked (error 204). Real play = dual-boot Windows on NVMe.
#   fortnite / fn           status
#   fortnite play / fn-go   reboot to Windows if available (real EAC)
#   fortnite windows / fn-win   same, explicit
#   fortnite kb / fn-kb     cloud fallback only
#   fortnite launch         try Heroic Linux (blocked until Epic enables)
#   fortnite-vm / fn-vm     VFIO Windows VM on Ubuntu (GPU passthrough)
alias fn-vm='~/bin/fortnite-vm'
alias fortnite-vm='~/bin/fortnite-vm'
alias fn='~/bin/fortnite'
alias fortnite='~/bin/fortnite'
alias fn-go='~/bin/fortnite play'
alias fortnite-go='~/bin/fortnite play'
alias fn-win='~/bin/fortnite windows'
alias fortnite-win='~/bin/fortnite windows'
alias fn-kb='~/bin/fortnite kb'
alias fortnite-kb='~/bin/fortnite kb'
alias fortnite-cloud='~/bin/fortnite kb'

# Infinity Arcade (infity arcade) — AI-powered game generator + playable retro-style arcade
# Uses local LLM (lemonade-server + Qwen3-1.7B on Vulkan) to generate unique pygame games from prompts.
# Also has built-in demos. Launch with arcade (wrapper adds perf wrappers like atm-snap).
# CLI for the AI backend: lemonade status | list | load <model> | pull <name>
alias arcade='~/bin/arcade'
alias inf-arcade='~/bin/arcade'
alias infarcade='~/bin/arcade'
alias lemonade='~/bin/lemonade'  # lemonade-server CLI (status, models, load for the arcade AI)

# Issue Agent — local GitHub issue triage + fix (Ollama + Aider + gh)
# UI menu: issue-agent-ui   |  new window: issue-agent-open
alias ia='issue-agent'
alias ia-ui='issue-agent-ui'
alias ia-open='issue-agent-open'
alias ia-boost='issue-agent-boost'
alias ia-collect='issue-agent-collect'
alias ia-max='issue-agent-max'
alias ia-build='issue-agent-build'
alias ia-fleet='issue-agent-fleet'
alias ia-local='issue-agent-local'
alias ia-relentless='issue-agent-relentless'
alias ia-ci-heal='issue-agent-ci-heal'
alias ia-ci-watch='issue-agent-ci-watch'
alias ia-daemon='issue-agent-daemon'
alias ia-failures='issue-agent failures'
alias ia-watch='issue-agent-watch-all'
alias ia-heat='heat'
alias heat='~/bin/heat'
alias perf-max='~/bin/perf-max'
alias gh-auth-refresh='~/bin/gh-auth-refresh'
# Detached contribution loop — run before closing terminal (survives shell exit)
alias workshop-on='~/bin/workshop-on'
alias workshop-off='~/bin/workshop-off'
alias wo='~/bin/workshop-on'
alias wf='~/bin/workshop-off'

# iPad bridge — USB + Wi-Fi (KDE Connect, LocalSend, Syncthing, UxPlay)
alias ipad='~/bin/ipad'
alias ipad-st='~/bin/ipad status'
alias ipad-pair='~/bin/ipad pair'
alias ipad-mirror='~/bin/ipad mirror'
alias ipad-mount='~/bin/ipad mount'
alias ipad-inbox='~/bin/ipad inbox'
alias ipad-sync='~/bin/ipad sync-start'