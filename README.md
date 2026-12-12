# Ubuntu LTS + KDE (Game-Optimized)

Repo ini membangun ISO **Ubuntu LTS (default 26.04 "resolute")** dengan **KDE Plasma**, paket desktop yang lebih smooth, dan **game optimizer** (tanpa Steam/launcher). Build berjalan otomatis di **GitHub Actions**.

## Isi
- **Desktop**: KDE Plasma, SDDM, PipeWire, Discover + Flatpak, font & ikon, animasi KDE dipercepat, latensi compositor rendah.
- **Game optimizer**: GameMode, MangoHud, vkBasalt, GOverlay, Vulkan/Mesa, zram (zstd), earlyoom, sysctl tuning (`vm.max_map_count`, BBR, dll.), I/O scheduler udev rules. Pakai `game-run ./game` (atau `game-run --hud ./game`).
- **GRUB**: tema sendiri yang ringan (warna polos + 1 PNG 1x1, tanpa gambar background besar) supaya cepat dirender CPU.
- **RPCS3** (emulator PS3, AppImage resmi) sudah terpasang di `/opt/rpcs3`; jalankan `rpcs3` atau lewat menu. **Firmware PS3 tidak ikut dibundel** (hak cipta Sony): buka RPCS3 -> *File -> Install Firmware*, ia mengunduhnya langsung dari server resmi Sony.
- **Tidak ada** Steam, Lutris, Heroic, dll. (bisa kamu pasang sendiri via Flatpak).

## Build ISO
1. Tab **Actions** -> **Build ISO** -> **Run workflow** (pilih codename; centang *publish_release* kalau mau masuk Release).
2. Unduh ISO dari **Artifacts** (atau dari **Releases**). Verifikasi dengan file `.sha256`.
3. Tulis ke flashdisk (Ventoy / `dd` / balenaEtcher).

## Alternatif: ubah Ubuntu yang sudah terpasang
```bash
git clone <url-repo-ini> && cd ubuntu-kde-gamer-iso
sudo ./scripts/post-install.sh
```

## Catatan
- Paket yang tidak ada di rilis target otomatis dilewati (lihat warning di log Actions).
- Installer ISO memakai Calamares; di Ubuntu 26.04 konfigurasinya masih berubah-ubah, jadi kalau installer bermasalah gunakan jalur `post-install.sh` di atas.
- Tema GRUB dipasang di sistem hasil instalasi (`/usr/share/grub/themes/gamerkde`); menu boot ISO live memakai tema bawaan.
