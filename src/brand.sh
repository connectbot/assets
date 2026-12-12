# Source from the repository root after fonts.sh. The title aligns with the top of the logo.
width=448
brand=(
    assets/connectbot-promo-bg.png -background '#0c1c21' -alpha remove
    -fill '#06161dc4' -draw 'rectangle 0,0 1024,500'
    '(' assets/connectbot-logo-512.png -resize 304x304 ')' -gravity west -geometry +87+0 -composite
    -gravity center -density 72 -background none
    '(' -font "$font" -pointsize 176 -fill white pango:ConnectBot -trim +repage -resize "${width}x" ')' -geometry +155-74 -composite
)
