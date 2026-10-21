#!/usr/bin/env bash
# Render the PNG and ICO files from the SVG sources in this directory.
# Needs resvg and ImageMagick (brew install resvg imagemagick).
set -euo pipefail
cd "$(dirname "$0")"
out=png
mkdir -p "$out"

for m in mark mark-dark mark-ink mark-milk; do resvg -w 512 -h 512 "$m.svg" "$out/$m-512.png"; done
for l in lockup lockup-dark; do resvg -h 256 "$l.svg" "$out/$l.png"; done

# Org avatar and the repository social preview (both uploaded by hand on GitHub)
resvg -w 1024 -h 1024 avatar.svg "$out/avatar-1024.png"
resvg -w 1280 -h 640 social.svg "$out/social.png"

# Favicons use the small glyph, which stays legible at 16 px
tmp=$(mktemp -d)
for s in 16 32 48; do resvg -w $s -h $s mark-small.svg "$tmp/f$s.png"; done
magick "$tmp/f16.png" "$tmp/f32.png" "$tmp/f48.png" "$out/favicon.ico"
rm -rf "$tmp"

echo "Rendered into $out/"
