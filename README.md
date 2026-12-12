# ConnectBot Assets

Google Play feature graphics for ConnectBot.

## Build the graphics

Install Make, Bash, ImageMagick 7 with Pango support, Fontconfig and a licensed
copy of Essential PragmataPro. Both sets use Noto Sans Arabic, Hebrew,
Devanagari, Thai and CJK (JP, KR, SC, TC). Fonts are resolved locally
through Fontconfig.

Run these commands from the repository root.

```sh
make                                  # Original graphics and preview in output/
make output/connectbot-promo.en.png   # A single locale
make pq                               # Post-Quantum graphics and preview
make -B all pq                        # Rebuild both sets after font changes
```

## Terminal artwork

Both banners use the [wide terminal](assets/connectbot-terminal.svg).
The screen has a uniform cyan frame and an angular prompt. The Android
launcher icon is maintained separately in the app repository.

The PNG export is checked in so normal builds only need ImageMagick.
After editing the SVG, refresh the export with Inkscape and rebuild both sets.

```sh
inkscape assets/connectbot-terminal.svg -o assets/connectbot-terminal.png
make all pq
```

## Original banner

[Preview all graphics](output/preview.jpg) or open the
[English Play feature graphic](output/connectbot-promo.en.png).

Edit [text/headlines.tsv](text/headlines.tsv) for the original banner.
Both sets use a UTF-8 file with one locale suffix and one headline per
line, separated by a single tab. In the original banner, use a literal
`\n` to split the subtitle into two lines. Both lines scale together.
Keep locale suffixes in the same order in both files so the preview
sheets can be compared side by side. Run `make all pq` and review the
line breaks after adding a language. Both renderers use `src/fonts.sh`
for locale-specific font selection.

## Post-Quantum SSH campaign

[Preview all graphics](campaigns/pq/preview.jpg) or open the
[English Play feature graphic](campaigns/pq/output/connectbot-pq.en.png).
Both campaigns use the same icon, background and title from `src/brand.sh`.

Edit `campaigns/pq/headlines.tsv` to change the localized headlines.
The three text lines share a 448 px column. The renderer trims and scales
each line proportionally and adds tracking to shorter CJK headlines.
The tab-separated source pairs each asset suffix with a localized headline.
Arabic and Hebrew use a leading right-to-left mark to position SSH correctly.
The outputs are 1024 × 500 RGB PNGs. The preview sheet is for review only.

For Play, match the language prefix to the file suffix. Use `es` for es-419,
es-ES and es-US, `he` for iw-IL and `nb` for no-NO. Keep the country suffix
with an underscore for pt_BR, pt_PT, zh_CN and zh_TW.

Suggested English alt text — ConnectBot supports post-quantum SSH with
ML-KEM or SNTRUP761 key exchange and ML-DSA signatures on compatible systems.
