# ConnectBot Assets

Google Play listings and feature graphics for ConnectBot.

## Google Play listings

Edit the [main listing](google-play/listings/) in the directory for the
Google Play locale. Each locale has three UTF-8 files, one for each field.

| File | Character limit |
| --- | ---: |
| [title.txt](google-play/listings/en-US/title.txt) | 30 |
| [short-description.txt](google-play/listings/en-US/short-description.txt) | 80 |
| [full-description.txt](google-play/listings/en-US/full-description.txt) | 4,000 |

Use [en-US](google-play/listings/en-US/) as the English source for translations.

### Preview and publish

The [Google Play listings workflow](.github/workflows/play-listings.yml)
validates pull requests. Once configured, pushes to master preview changes
across all managed locales. Only text is included. Removing a locale from
Git leaves its existing Play listing intact.

To submit, open **Actions → Google Play listings → Run workflow** on master.
Leave **publish** unchecked for a preview. To request publication, check it
and review the new run’s summary before approving the **play-listings**
environment. Coordinate with app releases to avoid conflicting Play edits.

See the [Google Cloud, Play Console and GitHub setup guide](https://github.com/connectbot/actions/blob/900073d109e73011ecf514cedae9bc3f16603c38/play-listings/README.md)
before enabling previews or updating the workflow pin.

The main listing history starts with the archived v1.12.0 text. To see
changes for a locale, run `git log -p -- google-play/listings/en-US/`
with its locale code.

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
