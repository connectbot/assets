#!/usr/bin/env bash
# Run from the repository root with a locale suffix and output PNG.
set -euo pipefail
source src/fonts.sh

locale=$1
subtitle=$(awk -F '\t' -v locale="$locale" '$1 == locale { if (NF != 2 || !$2) exit 1; print $2; count++ }
    END { if (count != 1) exit 1 }' text/headlines.tsv) || {
    echo "Expected one headline for $locale in text/headlines.tsv" >&2
    exit 1
}
source src/brand.sh
face=$(headline_font "$locale")
mkdir -p "$(dirname "$2")"

# Fit the translated lines as one block to keep a consistent type size.
subtitle=${subtitle//\\n/$'\n'}
magick "${brand[@]}" \
    \( -font "$face" -pointsize 96 -fill '#80dbff' -define pango:markup=false \
       -define pango:align=center "pango:$subtitle" -trim +repage -resize "${width}x116" \) \
    -geometry +155+50 -composite -strip -depth 8 "PNG24:$2"
