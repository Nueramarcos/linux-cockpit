# All storage under /mnt (mount-all-ssd)

storage() {
  echo "Storage mounts:"
  if command -v findmnt >/dev/null; then
    findmnt -R /mnt -o TARGET,SOURCE,FSTYPE,SIZE,AVAIL 2>/dev/null
  else
    df -hT /mnt/* 2>/dev/null
  fi
}

[[ -d /mnt/ssd-nvme ]]          && alias nvme='cd /mnt/ssd-nvme' ssd='cd /mnt/ssd-nvme'
[[ -d /mnt/ssd-adata ]]         && alias adata='cd /mnt/ssd-adata'
[[ -d /mnt/hdd-data ]]          && alias hdd='cd /mnt/hdd-data'
[[ -d /mnt/win-samsung ]]       && alias winsam='cd /mnt/win-samsung'
[[ -d /mnt/win-nvme-recovery ]] && alias winrec='cd /mnt/win-nvme-recovery'
[[ -d /mnt/hdd-efi ]]           && alias hdd-efi='cd /mnt/hdd-efi'
[[ -d /mnt/nvme-efi ]]          && alias nvme-efi='cd /mnt/nvme-efi'
[[ -d /mnt ]]                   && alias mnts='cd /mnt'