#!/bin/sh
set -eu
site="${1:-site}"
font=DejaVu-Sans-Bold
magick -background none "$site/favicon.svg" -resize 32x32 "$site/favicon-32.png"
magick -background none "$site/favicon.svg" -resize 180x180 "$site/apple-touch-icon.png"
magick -background none "$site/favicon.svg" -define icon:auto-resize=64,48,32,16 "$site/favicon.ico"
magick -size 1200x630 xc:'#0b0d0f' \
  \( "$site/assets/hero.jpg" -auto-orient -resize '600x630^' -gravity center -extent 600x630 \) \
  -gravity northwest -geometry +600+0 -composite \
  -fill '#ff6a00' -draw 'rectangle 0,0 11,629 rectangle 0,615 599,629' \
  -font "$font" -gravity northwest -fill '#ffb020' -pointsize 25 -annotate +48+83 'RIVERA, URUGUAY' \
  -fill '#f2f4f6' -pointsize 93 -annotate +43+150 'HANGAR' \
  -fill '#ff6a00' -pointsize 42 -annotate +47+268 'CHAPA Y PINTURA' \
  -fill '#f2f4f6' -pointsize 29 -annotate +48+343 'Estética automotriz' \
  -fill '#a7b0ba' -pointsize 25 -annotate +48+389 'Autos y motos' \
  -fill '#25d366' -pointsize 26 -annotate +48+507 'Presupuestos por WhatsApp' \
  -strip -sampling-factor 4:2:0 -quality 87 "$site/assets/og-hangar.jpg"
