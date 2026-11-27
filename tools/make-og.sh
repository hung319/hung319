#!/bin/sh
set -e
cd "$(dirname "$0")/.."

BOLD=/usr/share/fonts/opensans/OpenSans-Bold.ttf
SEMI=/usr/share/fonts/opensans/OpenSans-SemiBold.ttf
REG=/usr/share/fonts/opensans/OpenSans-Regular.ttf

# 1. nền pastel chéo
magick -size 1200x630 -define gradient:angle=135 gradient:'#fff8fc-#eee2ff' bg.png

# 2. hai vệt sáng mờ
magick bg.png \
  \( -size 520x520 xc:none -fill '#ff9ec455' -draw 'circle 260,260 260,0' -blur 0x70 \) -geometry +740-90 -compose over -composite \
  \( -size 520x520 xc:none -fill '#9fd4ff55' -draw 'circle 260,260 260,0' -blur 0x70 \) -geometry +60+400 -compose over -composite \
  bg2.png

# 3. logo tròn
magick six.webp -resize 340x340 -alpha set -background none \
  \( -size 340x340 xc:none -fill white -draw 'circle 170,170 170,0' \) \
  -compose DstIn -composite logo.png

# 4. ghép chữ
magick bg2.png logo.png -geometry +96+145 -compose over -composite \
  -font "$BOLD" -pointsize 132 -fill '#8a4f74' -annotate +500+300 'SIX' \
  -font "$SEMI" -pointsize 34 -fill '#7d6c86' -annotate +504+362 'dev · anime · onii-chan wa oshimai!' \
  -font "$REG" -pointsize 30 -fill '#f2679b' -annotate +504+420 'hung319.is-a.dev' \
  -font "$REG" -pointsize 26 -fill '#9a8aa4' -annotate +504+494 'theme: Mahiro Oyama (Onimai)' \
  og.png

rm -f bg.png bg2.png logo.png
identify og.png
