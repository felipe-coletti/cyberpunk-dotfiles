#!/usr/bin/env bash
# Takes a screenshot and saves it to the screenshots folder, inside the
# pictures folder, both named in the system language (Pictures/Screenshots,
# Imagens/Capturas de tela…)
# Usage: screenshot.sh [area]   (no argument: the whole screen)
#        screenshot.sh --folder (only prints the folder path, used by the installer)

set -euo pipefail

# The screenshots folder name, as in GNOME and KDE
lang="${LC_ALL:-${LC_MESSAGES:-${LANG:-}}}"
case "${lang%%.*}" in
    pt_PT*) name="Capturas de ecrã" ;;
    pt*)    name="Capturas de tela" ;;
    es*)    name="Capturas de pantalla" ;;
    fr*)    name="Captures d’écran" ;;
    de*)    name="Bildschirmfotos" ;;
    ru*)    name="Снимки экрана" ;;
    zh*)    name="截图" ;;
    id*)    name="Tangkapan layar" ;;
    ar*)    name="لقطات الشاشة" ;;
    hi*)    name="स्क्रीनशॉट" ;;
    bn*)    name="স্ক্রিনশট" ;;
    *)      name="Screenshots" ;;
esac

pictures=$(xdg-user-dir PICTURES 2>/dev/null || true)
if [[ -z "$pictures" || "$pictures" == "$HOME" ]]; then
    pictures="$HOME/Pictures"
fi

dir="$pictures/$name"
if [[ "${1:-}" == "--folder" ]]; then
    echo "$dir"
    exit 0
fi
mkdir -p "$dir"
file="$dir/screenshot-$(date +%Y%m%d-%H%M%S).png"

if [[ "${1:-}" == "area" ]]; then
    region=$(slurp) || exit 0   # Esc cancels the selection
    grim -g "$region" "$file"
else
    grim "$file"
fi
