#!/bin/sh
# Render every page of the Halbeisen PDF to work/halbeisen/pages/pNNN.png and pNNN.txt.
# Also renders work/halbeisen/pages/hires/pNNN.png at HIRES_DPI (default 300; HIRES_DPI=0 skips them).
# Usage: render_pages.sh [PDF] [DPI]
#   PDF  the owner's copy of the book (under the references directory); or set HB_PDF instead of passing it.
#   DPI  defaults to 150.
# NNN is the 1-based PDF page index, zero-padded to 3 digits. The printed page is NOT a fixed offset
# (the PDF omits blank versos: offset 16 at the front, 3 at the back); see pages/page-map.tsv.
# Idempotent: existing pNNN.png / pNNN.txt are skipped (delete them to re-render). JOBS=n for parallelism.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
out="$here/../pages"
pdf=${1:-}
[ -n "$pdf" ] || pdf=${HB_PDF:-}
[ -n "$pdf" ] && [ -f "$pdf" ] || { echo "render_pages.sh: pass the PDF path as the first argument or set HB_PDF" >&2; exit 2; }
dpi=${2:-150}
jobs=${JOBS:-8}
hires=${HIRES_DPI:-300}
mkdir -p "$out" "$out/hires"
n=$(pdfinfo "$pdf" | awk '/^Pages:/ {print $2}')
# Args: $1 out, $2 dpi, $3 pdf, $4 hires dpi; xargs appends the page as $5 (xargs -I is avoided: macOS caps its replacement at 255 bytes).
seq 1 "$n" | xargs -P "$jobs" -n 1 sh -c '
  p=$(printf "%03d" "$5"); o="$1/p$p"
  [ -s "$o.png" ] || { pdftoppm -f "$5" -l "$5" -r "$2" -png -singlefile "$3" "$o.tmp" && mv "$o.tmp.png" "$o.png"; }
  [ -e "$o.txt" ] || { pdftotext -layout -f "$5" -l "$5" "$3" "$o.tmp.txt" && mv "$o.tmp.txt" "$o.txt"; }
  h="$1/hires/p$p"
  [ "$4" -eq 0 ] || [ -s "$h.png" ] || { pdftoppm -f "$5" -l "$5" -r "$4" -png -singlefile "$3" "$h.tmp" && mv "$h.tmp.png" "$h.png"; }
' sh "$out" "$dpi" "$pdf" "$hires"
echo "rendered $n pages at ${dpi} dpi into $out: $(ls "$out" | grep -c '\.png$') png, $(ls "$out" | grep -c '\.txt$') txt"; echo "hires: $(ls "$out/hires" | grep -c "png$") png at ${hires} dpi"
"$here/page_map.py"
