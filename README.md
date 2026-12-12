# ConnectBot Assets

Google Play feature graphics for ConnectBot.

## Build the graphics

Install Make, Bash, ImageMagick 7 with Pango support, Fontconfig and a licensed
copy of Essential PragmataPro. Install Noto Sans Arabic, Hebrew,
Devanagari, Thai and CJK (JP, KR, SC, TC). Fonts are resolved locally
through Fontconfig.

Run these commands from the repository root.

```sh
make                                  # Original graphics and preview in output/
make output/connectbot-promo.en.png   # A single locale
make -B all                           # Rebuild after font changes
```

## Original banner

[Preview all graphics](output/preview.jpg) or open the
[English Play feature graphic](output/connectbot-promo.en.png).

Edit [text/headlines.tsv](text/headlines.tsv) for the original banner.
Use UTF-8 with one locale suffix and one headline per
line, separated by a single tab. In the original banner, use a literal
`\n` to split the subtitle into two lines. Both lines scale together.
Review line breaks in the preview sheet after adding a language.
Use `src/fonts.sh` for locale-specific font selection.
