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
# A literal \n in the TSV requests a line break without enabling Pango markup.
wrap=(-size 556x)
if [[ $subtitle == *'\n'* ]]; then
    subtitle=${subtitle//\\n/$'\n'}
    wrap=()
fi
face=$(headline_font "$locale")
mkdir -p "$(dirname "$2")"

# Approximate the original 20 px expansion and feathering on the alpha mask.
# Pad before blurring so the shadow extends past the text and logo bounds.
shadow=(
    -bordercolor none -border 48
    '(' +clone -alpha extract -virtual-pixel black
        -blur 0x10 -threshold 1% -blur 0x5.5
        -background black -alpha shape -channel A -evaluate multiply 0.56 +channel ')'
    +swap -compose over -composite
)

# At 96 DPI, 78 and 38.25 points reproduce the 104 and 51 px GIMP sizes.
magick -respect-parentheses assets/connectbot-promo-bg.png -background black -alpha remove \
    \( assets/connectbot-logo-512.png "${shadow[@]}" \) -geometry +32-54 -composite \
    -density 96 -background none -fill white -define pango:markup=false -define pango:align=center \
    \( -size 584x -font "$font" -pointsize 78 pango:ConnectBot "${shadow[@]}" \) -geometry +342+82 -composite \
    \( "${wrap[@]}" -font "$face" -pointsize 38.25 "pango:$subtitle" -resize '556x206>' -gravity north -extent 556x206 "${shadow[@]}" \) -geometry +358+212 -composite \
    -strip -depth 8 "PNG24:$2"
