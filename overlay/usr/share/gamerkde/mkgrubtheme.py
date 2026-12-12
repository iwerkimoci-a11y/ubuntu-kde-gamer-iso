#!/usr/bin/env python3
"""Membuat tema GRUB ringan. Tanpa background gambar -> hanya warna polos
+ satu PNG 1x1 untuk highlight menu, jadi sangat cepat dirender CPU."""
import os, struct, sys, zlib

def png_1x1(rgb):
    def chunk(t, d):
        c = struct.pack(">I", len(d)) + t + d
        return c + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
    raw = b"\x00" + bytes(rgb)
    return (b"\x89PNG\r\n\x1a\n"
            + chunk(b"IHDR", struct.pack(">IIBBBBB", 1, 1, 8, 2, 0, 0, 0))
            + chunk(b"IDAT", zlib.compress(raw))
            + chunk(b"IEND", b""))

THEME = '''desktop-color: "#0b0f1a"
title-text: ""

+ label {
  top = 8%
  left = 0
  width = 100%
  align = "center"
  text = "Pilih sistem operasi"
  color = "#9fb4ff"
}

+ boot_menu {
  left = 25%
  top = 20%
  width = 50%
  height = 55%
  item_height = 36
  item_padding = 10
  item_spacing = 6
  item_color = "#cbd5e1"
  selected_item_color = "#ffffff"
  selected_item_pixmap_style = "select_*.png"
  scrollbar = false
}

+ progress_bar {
  id = "__timeout__"
  left = 25%
  top = 80%
  width = 50%
  height = 8
  show_text = false
  fg_color = "#3b82f6"
  bg_color = "#1e293b"
  border_color = "#1e293b"
}

+ label {
  top = 90%
  left = 0
  width = 100%
  align = "center"
  text = "Atas/Bawah: pilih   Enter: boot   e: edit   c: konsol"
  color = "#64748b"
}
'''

def main():
    dest = sys.argv[1] if len(sys.argv) > 1 else "/usr/share/grub/themes/gamerkde"
    os.makedirs(dest, exist_ok=True)
    with open(os.path.join(dest, "theme.txt"), "w") as f:
        f.write(THEME)
    with open(os.path.join(dest, "select_c.png"), "wb") as f:
        f.write(png_1x1((29, 78, 216)))
    print("Tema GRUB ditulis ke", dest)

main()
