#!/usr/bin/env python3
"""Write pages/page-map.tsv: PDF page index -> printed page number, from the running heads of pNNN.txt.

The offset between PDF index and printed page is NOT constant in this PDF (15 near the front,
3 near the back: the e-book omits blank pages). Pages without a running head (chapter openings,
blank pages) get the number implied by the next/previous headed page, marked `inferred`.
Usage: page_map.py   (after render_pages.sh)
"""
import pathlib, re
pages = pathlib.Path(__file__).resolve().parent.parent / "pages"
txts = sorted(pages.glob("p[0-9][0-9][0-9].txt"))
seen = {}
for t in txts:
    i = int(t.stem[1:])
    first = next((l for l in t.read_text(errors="replace").splitlines() if l.strip()), "")
    # odd pages: "Section title 327"; even pages: "84 4 Chapter title". Prefer a trailing number.
    m = re.search(r"\s(\d+)\s*$", first) or re.match(r"^\s*(\d+)\s", first)
    roman = re.search(r"\s([ivxlc]+)\s*$", first)
    if m: seen[i] = (m.group(1), "head")
    elif roman: seen[i] = (roman.group(1), "head")
# A chapter-opening page starts with its chapter number, which looks like a running head: keep an
# arabic head only if a neighbouring head implies the same offset; re-infer the rest.
def off(j): return j - int(seen[j][0]) if j in seen and seen[j][0].isdigit() else None
bad = [i for i in seen if seen[i][0].isdigit() and off(i) not in (off(i - 1), off(i + 1))]
for i in bad: del seen[i]
idx = [i for i in seen if seen[i][0].isdigit()]
out = []
for t in txts:
    i = int(t.stem[1:])
    if i in seen: out.append((i, *seen[i])); continue
    nxt = min((j for j in idx if j > i), default=None)
    guess = ""
    # Blank versos are missing from the PDF, so an unheaded chapter-opening page belongs to the
    # stretch that follows it. A part-title page is taken to end the previous stretch (a guess:
    # it may itself be preceded by an omitted blank, so `inferred` part pages can be off by one).
    prv = max((j for j in idx if j < i), default=None)
    first = next((l for l in txts[i - 1].read_text(errors="replace").splitlines() if l.strip()), "")
    if re.match(r"^\s*Part\s+[IVX]+\s*$", first) and prv is not None:
        guess = str(int(seen[prv][0]) + (i - prv))
    elif re.match(r"^\s*Part\s+I\s*$", first):
        guess = "1"
    elif nxt is not None:
        guess = str(int(seen[nxt][0]) - (nxt - i))
        if int(guess) < 1: guess = ""
    out.append((i, guess, "inferred" if guess else "unknown"))
with open(pages / "page-map.tsv", "w") as f:
    f.write("pdf_index\tprinted\tsource\n")
    for i, p, s in out: f.write(f"p{i:03d}\t{p}\t{s}\n")
print(f"wrote {pages/'page-map.tsv'}: {sum(s=='head' for _,_,s in out)} headed, "
      f"{sum(s=='inferred' for _,_,s in out)} inferred, {sum(s=='unknown' for _,_,s in out)} unknown")
