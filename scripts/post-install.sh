#!/usr/bin/env bash
# Ubah Ubuntu LTS yang SUDAH terpasang menjadi KDE + game-optimized (tanpa Steam).
# Jalankan:  sudo ./scripts/post-install.sh
set -euo pipefail
[[ $EUID -eq 0 ]] || { echo "Jalankan dengan sudo."; exit 1; }
cd "$(dirname "$0")/.."

export DEBIAN_FRONTEND=noninteractive
apt-get update
apt-get install -y debconf-utils >/dev/null
echo "sddm shared/default-x-display-manager select sddm" | debconf-set-selections

rm -rf /tmp/gamerkde-pkgs
mkdir -p /tmp/gamerkde-in
cp packages/desktop.list packages/gaming.list packages/base.list /tmp/gamerkde-in/
scripts/filter-packages.sh /tmp/gamerkde-in /tmp/gamerkde-pkgs

mapfile -t PKGS < <(cat /tmp/gamerkde-pkgs/*.list)
apt-get install -y --no-install-recommends "${PKGS[@]}"

cp -a overlay/. /
/usr/share/gamerkde/configure.sh
sysctl --system >/dev/null || true
update-grub
echo
echo "Selesai. Reboot, lalu pilih sesi 'Plasma (Wayland)' di layar login."
