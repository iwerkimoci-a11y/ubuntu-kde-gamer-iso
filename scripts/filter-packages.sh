#!/usr/bin/env bash
# Menyaring daftar paket: hanya yang benar-benar ada di rilis Ubuntu target.
# Pemakaian: filter-packages.sh <folder-berisi-*.list> <folder-output>
set -euo pipefail
in="$1"; out="$2"
mkdir -p "$out"
apt-get update -qq >/dev/null 2>&1 || apt-get update -qq
skipped=0
for f in "$in"/*.list; do
  name=$(basename "$f")
  : > "$out/$name"
  while read -r pkg _; do
    [[ -z "$pkg" || "$pkg" == \#* ]] && continue
    cand=$(apt-cache policy "$pkg" 2>/dev/null | awk '/Candidate:/{print $2}')
    if [[ -n "$cand" && "$cand" != "(none)" ]]; then
      echo "$pkg" >> "$out/$name"
    else
      skipped=$((skipped+1))
      if [[ -n "${GITHUB_ACTIONS:-}" ]]; then echo "::warning::paket tidak ada, dilewati: $pkg ($name)"
      else echo "[lewati] $pkg tidak ditemukan ($name)"; fi
    fi
  done < "$f"
done
echo "Selesai. Paket dilewati: $skipped"
