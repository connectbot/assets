ASSETS := assets/connectbot-logo-512.png assets/connectbot-promo-bg.png
LOCALES := $(shell cut -f1 text/headlines.tsv)
OUTPUT := $(addprefix output/connectbot-promo.,$(addsuffix .png,$(LOCALES)))

.PHONY: all pq
all: output/preview.jpg

output/preview.jpg: $(OUTPUT)
	magick montage $^ -tile 4x -geometry 265x130+2+2 -background '#384249' "$@"

output/connectbot-promo.%.png: text/headlines.tsv src/create-play-promo.sh src/fonts.sh src/brand.sh $(ASSETS)
	bash src/create-play-promo.sh "$*" "$@"

pq:
	bash campaigns/pq/render.sh
