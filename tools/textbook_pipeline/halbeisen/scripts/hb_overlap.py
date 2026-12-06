#!/usr/bin/env python3
"""Copyright overlap check: no comment or docstring of the Halbeisen Lean tree may copy a run of the book.

  hb_overlap.py                 check every file of lean/Textbooks/Halbeisen/** (exit 1 on any hit)
  hb_overlap.py FILE...         check only these files (agents run it on their own file)
  options: --min N (default 9)  shortest reported run of consecutive matching words
           --wide               compare against every page of the file's chapter, not only its item's pages

Each comment and docstring (`--`, `/- -/`, `/-- -/`, `/-! -/`) is compared with the transcriptions
(transcription/pNNN.md) of the pages of the item the file belongs to (items/chNN.json, DECISIONS F1): a glossary
file against every page of its chapter (Basic: the Chapter 3 notation pages). Both sides are normalised: lower
case, LaTeX commands and markup removed (\\mathfrak{c} -> c, \\omega -> omega and ω -> omega), punctuation dropped;
a "word" is then a run of letters/digits. Every maximal run of >= N consecutive words that also occurs
consecutively on those pages, and that contains at least 3 prose words (3 or more letters, not a Greek letter's
name: a run that is pure formula, such as a displayed condition, is not prose and is not reported), is reported
as `file:line: run of K words` — never the text itself, so the output
can be pasted anywhere. Reword the comment (paraphrase, cite by number) and rerun. The copyright header and the
fixed AI-disclosure paragraph are ours and cannot match the book.
"""
from __future__ import annotations

import argparse
import pathlib
import re
import sys
import unicodedata

from hb_common import BASIC_PAGES, CHAPTERS, HAL, LT, TRANSCRIPTION, comment_spans, lean_rel, load_items

GREEK = {"alpha": "α", "beta": "β", "gamma": "γ", "delta": "δ", "epsilon": "ε", "varepsilon": "ε", "zeta": "ζ",
         "eta": "η", "theta": "θ", "iota": "ι", "kappa": "κ", "lambda": "λ", "mu": "μ", "nu": "ν", "xi": "ξ",
         "pi": "π", "rho": "ρ", "sigma": "σ", "tau": "τ", "phi": "φ", "varphi": "φ", "chi": "χ", "psi": "ψ",
         "omega": "ω", "Gamma": "Γ", "Delta": "Δ", "Lambda": "Λ", "Sigma": "Σ", "Phi": "Φ", "Psi": "Ψ", "Omega": "Ω"}
NAMES = {v: k.lower() for k, v in GREEK.items()}
GREEK_NAMES = {k.lower() for k in GREEK}


def words(text: str) -> list[tuple[str, int]]:
    """Normalised words with their offsets in `text`."""
    t = re.sub(r"\\(" + "|".join(sorted(GREEK, key=len, reverse=True)) + r")(?![A-Za-z])",
               lambda m: " " + GREEK[m.group(1)] + " ", text)
    t = re.sub(r"\\[A-Za-z]+\*?", " ", t)            # \mathfrak, \operatorname, \text, … (their argument stays)
    out = []
    for m in re.finditer(r"[^\W_]+", t):
        w = unicodedata.normalize("NFKC", m.group(0)).lower()
        w = "".join(NAMES.get(ch, ch) for ch in w)
        out.append((w, m.start()))
    return out


def page_words(pages) -> list[str]:
    seq: list[str] = []
    for p in pages:
        f = TRANSCRIPTION / f"p{int(p):03d}.md"
        if f.exists():
            text = re.sub(r"<!--.*?-->", " ", f.read_text(), flags=re.S)
            seq += [w for w, _ in words(text)] + ["\0"]     # no run spans two pages
    return seq


def pages_of_file(rel: str, item_pages: dict[str, list[int]], wide: bool) -> list[int]:
    m = re.match(r"Halbeisen/Glossary/(Basic|Ch(\d\d))", rel)
    if m:
        if m.group(1) == "Basic":
            return BASIC_PAGES
        a, b, _ = CHAPTERS[int(m.group(2))]
        return list(range(a, b + 1))
    m = re.match(r"Halbeisen/Ch(\d\d)/", rel)
    if not m:
        return []
    ch = int(m.group(1))
    if wide or rel not in item_pages:
        a, b, _ = CHAPTERS[ch]
        return list(range(a, b + 1))
    return item_pages[rel]


def runs(comment_ws: list[tuple[str, int]], page_seq: list[str], n: int) -> list[tuple[int, int]]:
    """Maximal runs (start index into comment_ws, length) of >= n words occurring consecutively in page_seq."""
    if len(comment_ws) < n or len(page_seq) < n:
        return []
    grams = {tuple(page_seq[i:i + n]) for i in range(len(page_seq) - n + 1)}
    cw = [w for w, _ in comment_ws]
    hit = [tuple(cw[i:i + n]) in grams for i in range(len(cw) - n + 1)]
    out, i = [], 0
    while i < len(hit):
        if hit[i]:
            j = i
            while j + 1 < len(hit) and hit[j + 1]:
                j += 1
            run = cw[i:j + n]
            if sum(1 for w in run if len(w) >= 3 and w.isalpha() and w not in GREEK_NAMES) >= 3:
                out.append((i, j - i + n))
            i = j + 1
        else:
            i += 1
    return out


def check(path: pathlib.Path, item_pages, n: int, wide: bool, cache: dict) -> list[str]:
    rel = path.resolve().relative_to(LT).as_posix()
    pages = tuple(pages_of_file(rel, item_pages, wide))
    if not pages:
        return []
    if pages not in cache:
        cache[pages] = page_words(pages)
    text = path.read_text()
    hits = []
    for a, b in comment_spans(text):
        ws = [(w, a + off) for w, off in words(text[a:b])]
        for start, length in runs(ws, cache[pages], n):
            line = text.count("\n", 0, ws[start][1]) + 1
            hits.append(f"{rel}:{line}: run of {length} words matching the book (pages "
                        f"{pages[0]}-{pages[-1]}): reword this comment/docstring")
    return hits


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("files", nargs="*")
    ap.add_argument("--min", type=int, default=9)
    ap.add_argument("--wide", action="store_true")
    a = ap.parse_args()
    item_pages = {}
    for ch in CHAPTERS:
        for it in load_items(ch):
            rel = lean_rel(it["id"], ch)
            if rel:
                item_pages[rel] = it.get("pages") or []
    files = [pathlib.Path(f) for f in a.files] if a.files else sorted(HAL.rglob("*.lean"))
    cache: dict = {}
    hits = []
    for f in files:
        hits += check(f, item_pages, a.min, a.wide, cache)
    print("\n".join(hits)) if hits else None
    print(f"OVERLAP FAIL: {len(hits)} run(s) of >= {a.min} words" if hits else f"OVERLAP OK ({len(files)} files)")
    return 1 if hits else 0


if __name__ == "__main__":
    sys.exit(main())
