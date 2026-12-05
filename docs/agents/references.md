# The reference copies

Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this before consulting or citing the books and papers in `references/`; the references policy itself is in `AGENTS.md`.

For a property-combination question, first consult the
[textbook result index](../../notes/literature-index/README.md), using
`uv run tools/literature_index.py find --query 'property,~other property'` or
`--text 'construction name'`. It covers the full π-Base vocabulary and records
unformalised source claims, exact locators and qualifications. Inspect the
original passage before using a lead; no match is not evidence of openness.

To find where a definition, theorem, example or problem is in any book or paper of the collection, use the
[reference index](../../notes/reference-index/README.md): `uv run tools/reference_index.py find --text 'TERMS'
[--kind K] [--source ID]`. It gives per-source structure, conventions and items with PDF and printed pages; its
entries are unverified machine-extracted leads, so read the passage itself before relying on one.

Files in `references/` (never modify, except the map below). Tracked files name each copy only by its source id,
which is the project's bibliography (BibTeX) key: an id of `data/sources/index.yaml` or a key of a monograph's
`extra_refs.bib`. (A monograph's generated `references.bib` holds only the entries it cites, so adding a source to the
index changes no monograph until one cites it.) The map from source id to local file is `references/SOURCES.json` (untracked, like all of
`references/`; never copy its file names into tracked files); `uv run tools/reference_index.py path ID` prints the
path of a source's copy. It was seeded from the earlier map `work/refs/FILES.md`, which is kept for history. "Text cache" lives under `work/refs/<id>/` (gitignored; regenerate with
`pdftotext -layout -f N -l N` if absent); where a cache has a `README.md`, it has the full page map, contents map and a
per-book note on conventions. Read those READMEs before quoting definitions: **the books bundle separation axioms
differently, per book/article/chapter** (summaries below and in the READMEs).

| id | what | copy | text layer | page offset (printed = PDF + k) | cache / contents map |
|---|---|---|---|---|---|
| `steen-seebach-2e` | *Counterexamples in Topology*, 2nd ed. (Dover 1995 reprint of Springer 1978) | PDF scan, 600 ppi | yes, OCR (spot-checked at PDF 40; not otherwise evaluated) | k = -15 (main matter) | `work/refs/steen-seebach-2e-text/` (text per page); chart images in `work/steen-seebach-2e/` |
| `engelking` | Engelking, *General Topology*, rev. ed. 1989 (Heldermann) | PDF scan | no embedded text; local OCR available, formulas need image checks | k = -6 | per-page OCR text in `work/reference-index/text/<key>/` (untracked; the key is the content-hash key in `work/reference-index/files.json`; regenerate with `uv run tools/reference_index.py scan` then `extract`, which runs Tesseract on 300 dpi renders and is resumable; formulas still need page-image checks) |
| `encyclopedia-general-topology` | *Encyclopedia of General Topology*, eds. Hart, Nagata, Vaughan (articles a-1..k-11, 2 columns); copy lacks title/copyright/contents pages | PDF, 506 pp. | yes (prose good, math partial, ligature "fi" = "Ý"); use `pages-raw/` to read | **varies by section**: PDF 5-29: -2; 30-78: +1; 79-147: +4; 148-225: +7; 226-287: +9; 288-331: +11; 332-343: +13; 344-399: +15; 400-428: +17; 429-506: +20 (index = printed 503-526) | `work/refs/encyclopedia-general-topology/` (`pages/`, `pages-raw/`, `README.md` = article table with codes/authors/pages) |
| `handbook-set-theoretic-topology` | Kunen & Vaughan (eds.), *Handbook of Set-Theoretic Topology*, North-Holland 1984, single volume, 24 chapters, printed pp. 1-1273 | PDF, 1241 pp., no contents page; also a DjVu copy of the same book, which has the contents page (DjVu page = printed + 6) | yes, OCR (prose good, math poor: "≤" appears as ",,;;;"); check images | **varies by chapter** (body offsets): ch1 -2, ch2 0, ch3 +2, ch4 +4, ch5 +5, ch6 +7, ch7 +9, ch8 +10, ch9 +11, ch10 +12, ch11 +14, ch12 +16, ch13 +17, ch14 +18, ch15 +19, ch16 +20, ch17 +21, ch18 +22, ch19 +23, ch20 +24, ch21 +26, ch22 +28, ch23 +30, ch24 +31, index +32; chapter title pages are one less; chapter first PDF pages: 4, 64, 110, 166, 197, 229, 287, 318, 337, 412, 490, 554, 587, 616, 667, 714, 741, 760, 805, 864, 888, 934, 1016, 1113, index 1233 | `work/refs/handbook-set-theoretic-topology/` (`pages/`, `README.md` = chapter table) |
| `willard` | Willard, *General Topology*, Dover 2004 reprint of Addison-Wesley 1970 | EPUB (Dover edition) | yes (XHTML; maths mostly Unicode, complex formulas are inline images) | none: EPUB has no page numbers; cite by section/item (e.g. 14.8) | `work/refs/willard/` (`text/chNN-sNN-*.txt` one file per section, `README.md`) |
| `mysior-1981` | Mysior, "A regular space which is not completely regular", Proc. AMS 81 (1981), no. 4, 652–653 | PDF, 2 pp. (publisher's file) | yes (prose good; ≤/≥ lost, check page images) | k = +651 (PDF 1 = p. 652) | `work/refs/mysior-1981/` (400 dpi page renders only) |

Bundling of separation axioms (short; details in the READMEs):
- Willard: regular, completely regular, normal, compact, locally compact, Lindelöf are all **unbundled** (no T1/Hausdorff);
  T3, T4, Tychonoff add T1; only **paracompact** includes Hausdorff (20.6).
- Encyclopedia: per article. d-2 assumes all spaces T1; d-5 compact unbundled but **locally compact includes Hausdorff**;
  d-6/d-8 compact, countably compact and Lindelöf unbundled; d-12 **paracompact includes Hausdorff**; many other articles open
  with "all spaces are Hausdorff / T1 / regular".
- Engelking: separation is built into the definitions. Regular (T3), Tychonoff (T3½, completely regular) and normal (T4) all include T1;
  compact, countably compact and sequentially compact include Hausdorff; paracompact includes Hausdorff (5.1); k-spaces are Hausdorff
  by definition (3.3); Lindelöf includes regular (3.8); pseudocompact includes Tychonoff (3.10). (Checked against the OCR page text.)
- Handbook: per chapter. Hodel (ch1): compact spaces are Hausdorff, T3 = T1 + regular; Burke (ch9): "space" = Hausdorff;
  Gruenhage (ch10): regular T1; van Mill (ch11): Tychonoff; Vaughan (ch12): T3 (regular T2); Nyikos (ch14): regular T2;
  Przymusinski (ch18): completely regular; Comfort (ch24): Tychonoff; Roitman (7) and Gardner-Pfeffer (22): Hausdorff.
- Scratch page images and transcription working files live under `work/` (gitignored).
