#!/usr/bin/env bash
# Render a separate Play feature graphic for each existing promotion locale.
set -euo pipefail
cd "$(dirname "$0")/../.."
source src/fonts.sh
source src/brand.sh
mkdir -p campaigns/pq/output
work=$(mktemp -d)
trap 'rm -f "$work/base.png" "$work/line.png"; rmdir "$work"' EXIT

# Scale the visible ink of each line proportionally to the same column width.
magick "${brand[@]}" \
    \( -font "$font" -pointsize 80 -fill '#e0edf2' 'pango:ML-KEM  SNTRUP  ML-DSA' -trim +repage -resize "${width}x" \) -geometry +155+92 -composite \
    "$work/base.png"

graphics=()
while IFS=$'\t' read -r locale headline; do
    # Extra Pango tracking keeps shorter CJK headlines from growing too tall.
    face=$(headline_font "$locale")
    case "$locale" in
        ja|zh_*) spacing=12500 ;;
        ko) spacing=5200 ;;
        *) spacing=0 ;;
    esac
    magick -density 72 -background none -font "$face" -pointsize 120 -fill '#80dbff' \
        "pango:<span letter_spacing=\"$spacing\">$headline</span>" -trim +repage -resize "${width}x" "$work/line.png"
    height=$(magick identify -format '%h' "$work/line.png")
    if (( height > 84 )); then
        echo "Headline for $locale is too tall at $height px. Check spacing and fonts." >&2
        exit 1
    fi
    graphic="campaigns/pq/output/connectbot-pq.$locale.png"
    magick "$work/base.png" -gravity center "$work/line.png" -geometry +155+18 -composite \
        -strip "PNG24:$graphic"
    graphics+=("$graphic")
done < campaigns/pq/headlines.tsv

magick montage "${graphics[@]}" -tile 4x -geometry 265x130+2+2 -background '#384249' campaigns/pq/preview.jpg
