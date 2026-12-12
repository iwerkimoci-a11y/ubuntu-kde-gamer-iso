#!/bin/sh
# Konfigurasi bersama: dipakai saat build ISO (chroot hook) dan post-install.sh
set -e
chmod +x /usr/local/bin/game-run /usr/share/gamerkde/mkgrubtheme.py 2>/dev/null || true

# Tema GRUB ringan
python3 /usr/share/gamerkde/mkgrubtheme.py /usr/share/grub/themes/gamerkde

# SDDM sebagai display manager
if [ -x /usr/bin/sddm ]; then
  echo /usr/bin/sddm > /etc/X11/default-display-manager
  mkdir -p /etc/systemd/system
  ln -sf /usr/lib/systemd/system/sddm.service /etc/systemd/system/display-manager.service
fi

# Servis optimasi
for s in zramswap earlyoom irqbalance NetworkManager; do
  systemctl enable "$s.service" 2>/dev/null || true
done
exit 0
