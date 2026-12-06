# Reference index

A high-level finding aid to the reference collection (the books and papers whose copies are kept, untracked, in
`references/`; see [`docs/agents/references.md`](../../docs/agents/references.md)). For each source it records what is
where: the structure (chapters, sections, articles), standing conventions, and the definitions, theorems, examples,
constructions, problems and similar items, each with its page and a one-sentence summary. Tools and agents use it to
find the passage to read before formalising or citing something.

**What it is not.** Every entry is an unverified, machine-extracted lead. Summaries are short paraphrases written
without checking the mathematics; labels, pages and conventions can be wrong, especially where the text came from
OCR. Inspect the original passage before relying on an entry, and never cite the index itself. A missing entry is no
evidence that a source lacks the result. The index is unrelated to the published site and to `content/`; nothing in
it is a claim of this project.

It differs from the [textbook result index](../literature-index/README.md), which records reviewed
property-combination claims from four books in π-Base vocabulary. This index covers the whole collection, at the
level of a book's own items, and is not reviewed entry by entry.

## Records

`sources/<source id>.json`, one per source:

- identification: `source_id`, the project's bibliography (BibTeX) key (an id of `data/sources/index.yaml` or a
  key of a monograph's `extra_refs.bib` when `existing_id` is true, otherwise a proposed new key in the style
  `author-year-keyword`), `title`, `authors`, `year`, `kind` (book, monograph, handbook, encyclopedia, survey, paper,
  problem-collection, lecture-notes, other), `edition_note`, `subject`;
- `pages` and `page_unit`: `pdf-page` (page of the local copy, 1-based) or `epub-unit` (for an e-book without page
  numbers: the unit is a section of the book, listed in `units`);
- `text_source` (text layer, OCR, earlier OCR, e-book sections) and `text_quality` (the indexing agents' grading of
  each chunk: good, partial or poor);
- `page_offsets`: ranges `{first_pdf, last_pdf, offset, votes}` in which printed page = PDF page + offset, found by
  voting over the printed page numbers the agents read; `page_offset_note` and `toc_pages` from identification;
- `overview`, `structure` (parts with PDF page ranges and a one-sentence summary), `conventions` (source-wide
  standing assumptions and terminology, e.g. which separation axioms are built into "compact"),
  `local_conventions` (assumptions declared at a particular page), `topics`, `caveats` (text quality, pages not
  indexed), `headings` (every heading the agents saw) and `item_counts`.

`sources/<source id>.items.jsonl`, one item per line, sorted by page:

```json
{"id": "<source id>:<pdf page>:<n>", "source_id": "…", "kind": "theorem", "label": "Theorem 3.1.9",
 "name": "Tychonoff theorem", "pdf_page": 125, "printed_page": "119", "printed_page_inferred": true,
 "section": "3.2 Operations on compact spaces", "summary": "…", "quote": "", "keywords": ["…"]}
```

`kind` is one of definition, theorem, proposition, lemma, corollary, example, construction, problem, exercise,
axiom, notation, remark, table, other. `label` is the printed label ("" for an unnumbered item); `name` a usual name
where one exists. `printed_page` is as read from the page, or inferred from `page_offsets` when
`printed_page_inferred` is true; for an e-book it is the book's own section or item number. `section` is the most
recent heading before the item. The `n` in the id numbers the items on a page, so ids are stable while a source's
outputs are unchanged.

## Searching

```sh
uv run tools/reference_index.py find --text 'Sorgenfrey square' [--kind example] [--source ID] [--limit 20]
uv run tools/reference_index.py find --label 'Theorem 3.1.9' --source engelking --format json
uv run tools/reference_index.py stats
```

`--text` matches every word (case-insensitive) against label, name, section, summary, quote and keywords. Plain
`grep` over `sources/*.items.jsonl` works too. To read the passage, open the copy at the PDF page given:
`uv run tools/reference_index.py path ID` prints the location of a source's copy, from the untracked map
`references/SOURCES.json` (see `docs/agents/references.md`).

## Quoting policy

Summaries are in our own words; the validator rejects a summary that copies twelve or more consecutive words of the
source. A verbatim `quote` is given only where exact wording matters (a definition whose phrasing is the point, a
problem's statement), is at most one sentence and at most thirty words, must be found in the source text near the
given page, and at most half the items of a chunk may carry one. The index records bare facts (labels, pages, what
is where) and never reproduces the sources' text beyond these short quotations.

## How far to trust an entry

Treat an entry as a pointer to a page, not as a statement of what the page says. Read the page, and its image when
formulas matter, before relying on a hypothesis, a symbol or a separation convention.

On 2026-12-05 an independent audit by Opus checked 310 randomly sampled entries against the pages they point to. (The
audit record is not tracked; it lives under `work/reference-index/`.) What it found:

- No wrong page number or label turned up in the sample. On 30 sampled pages, every definition, numbered statement,
  named example and problem had an entry.
- About 2% of the sampled entries (6 of 310; plausibly 1 to 4% overall) misstate the mathematics or the kind of
  statement. In every case a symbol or qualifier had been lost in text extraction. A further 4% are true but too thin
  to help. The Encyclopedia was the weakest source in the sample (3 of 44 entries).
- Entries without a label (prose statements rather than numbered ones) were about three times as likely to be wrong as
  labelled ones (5 of 188 against 1 of 122). About half of the theorem-like entries have no label.
- The `text_quality` grading does not predict where the errors are.
- Quotes are verbatim from the extracted text, so they carry its extraction errors, and many are the opening of a
  sentence rather than a whole one.
- For `willard` the copy is an e-book: `pdf_page` is a section number from the list in `units`, not a page, and
  `printed_page` is empty. Cite by section and item number.
- The per-source lists of conventions are incomplete, and the absence of a convention is no evidence. The audit found
  that the Engelking list omits that paracompact spaces and k-spaces are Hausdorff there by definition.
- Where an agent dropped a leading digit from a printed page of 1000 or more, the assembler restores it by adding
  1000 when that makes the page agree with its neighbours (287 entries of the Handbook).

## How it is built

The deterministic parts are in [`tools/reference_index.py`](../../tools/reference_index.py); the reading is done by
a workflow of small-model agents. All working files are under `work/reference-index/` (untracked).

1. `scan`: inventory the collection (`files.json`): a key per file (`f` + the first eight hex digits of its
   SHA-256), format, page count, whether the text layer is usable, and what to skip (exact duplicates, non-documents,
   superseded or duplicate copies). Special handling of particular copies (skips, an earlier OCR cache to reuse,
   e-book sections) comes from an untracked `overrides.json` keyed by content hash, so no tracked file names a copy.
2. `extract`: per-page text in `text/<key>/`: the text layer where usable, otherwise 300 dpi renders through
   Tesseract (in parallel, resumable); `src/<key>` links give agents a neutral path to the page images.
3. `plan`: chunks of about 36,000 characters (at most 14 pages) in `chunks/<key>/`, each page introduced by a
   `=== PDF page N ===` line; a `front.txt` (first pages and contents pages) per file; for each chunk a sidecar
   `.expect.json` of the numbered labels found at line starts; `known-sources.txt` (every bibliography key); and the workflow input
   `plan.json` (`plan --only KEY --max-chunks-per-file N -o FILE` writes a pilot plan).
4. The workflow: **identify** each file from its `front.txt` (`out/<key>.ident.json`, with the bibliographic fields
   read off the title page, checked by `check-ident`);
   **index** each chunk (`out/<chunk id>.json`, checked by `check-chunk`, which rejects invented or over-long quotes
   and unaccounted labels); **synthesise** each source from `outline KEY` (`out/<key>.source.json`, checked by
   `check-source`).
5. `assemble`: write `sources/` and the coverage table below, keeping one file per source id (the longer copy) and
   recording missing chunk outputs in the source's caveats. It also merges the source ids into the untracked map
   `references/SOURCES.json` (file, format, pages, hash and other copies of each id) and writes
   `work/reference-index/new-bibliography-entries.yaml`: proposed `data/sources/index.yaml` entries for the new ids,
   with fields left null where the title page did not show them. `check` validates the tracked index, including that
   no tracked index file names a local copy, and warns about an id that is not yet a bibliography key.

To extend the index after adding a copy to `references/`: rerun `scan`, `extract` and `plan`, run the workflow on the
new keys only, then `assemble` and `check`. Rebuilding from existing outputs needs only `assemble`.

Scale of this build: 47 sources, 655 chunks, 749 Haiku agents (47 identifications, 655 chunk readings, 47 source
syntheses), 39,435 items of which 3,836 carry a quote. Two bibliography entries
have no year because their copies print none (`nyikos-complete-normality-manifolds`, `moore-l-space-problem`).

## Coverage

<!-- coverage:start -->
| source | title | kind | pages | items | definition | theorem | example | construction | problem | other | text quality (chunks) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| `bardyla-nyikos-zdomskyy-2025` | Countably compact extensions and cardinal characteristics of the continuum | paper | 22 | 106 | 28 | 31 | 1 | 5 | 5 | 36 | partial 2 |
| `bing-1951-metrization` | Metrization of topological spaces | paper | 12 | 57 | 21 | 23 | 8 | 0 | 2 | 3 | partial 1 |
| `blass-2003-combinatorial-cardinal` | Combinatorial Cardinal Characteristics of the Continuum | survey | 104 | 365 | 75 | 52 | 5 | 13 | 13 | 207 | partial 8 |
| `blass-rupprecht-ultrafilters` | Ultrafilters and Cardinal Characteristics of the Continuum | lecture-notes | 26 | 134 | 35 | 16 | 0 | 1 | 3 | 79 | partial 2 |
| `ellentuck-1974-analytic-ramsey` | A New Proof that Analytic Sets are Ramsey | paper | 4 | 26 | 7 | 8 | 0 | 0 | 0 | 11 | partial 1 |
| `encyclopedia-general-topology` | Encyclopedia of General Topology | encyclopedia | 506 | 7970 | 2291 | 2963 | 631 | 201 | 300 | 1584 | good 12, partial 62 |
| `engelking` | General topology | book | 535 | 2540 | 410 | 427 | 142 | 6 | 519 | 1036 | good 1, partial 44 |
| `erdos-1940` | THE DIMENSION OF THE RATIONAL POINTS IN HILBERT SPACE | paper | 3 | 14 | 6 | 1 | 0 | 0 | 0 | 7 | partial 1 |
| `gao-2009-invariant-descriptive-set-theory` | Invariant Descriptive Set Theory | book | 370 | 1181 | 284 | 175 | 28 | 29 | 22 | 643 | good 7, partial 20 |
| `gillman-jerison` | Rings of Continuous Functions | book | 308 | 1538 | 196 | 207 | 67 | 23 | 107 | 938 | good 1, partial 22 |
| `halbeisen-2025-combinatorial-set-theory` | Combinatorial Set Theory: With a Gentle Introduction to Forcing | book | 619 | 1696 | 564 | 175 | 38 | 35 | 37 | 847 | good 8, partial 38 |
| `handbook-set-theoretic-topology` | Handbook of Set-Theoretic Topology | handbook | 1241 | 4731 | 1084 | 1152 | 347 | 100 | 281 | 1767 | good 1, partial 90 |
| `hart-van-mill-2025` | Problems on βN | paper | 25 | 216 | 33 | 84 | 2 | 2 | 73 | 22 | good 2, partial 1 |
| `heath-michael-1971` | A property of the Sorgenfrey line | paper | 5 | 15 | 2 | 1 | 1 | 0 | 1 | 10 | partial 1 |
| `jones-1958-moore-uniform` | Moore Spaces and Uniform Spaces | paper | 4 | 17 | 3 | 3 | 3 | 2 | 0 | 6 | partial 1 |
| `juhasz-1980-cardinal` | Cardinal Functions in Topology - Ten Years Later | monograph | 166 | 294 | 71 | 85 | 10 | 2 | 9 | 117 | partial 9, poor 3 |
| `kunen-1980-independence-proofs` | Set Theory: An Introduction to Independence Proofs | book | 328 | 1245 | 265 | 132 | 36 | 7 | 19 | 786 | partial 23 |
| `kunen-2009-foundations-of-mathematics` | The Foundations of Mathematics | book | 262 | 739 | 204 | 48 | 56 | 4 | 4 | 423 | partial 20 |
| `lipham-2018` | Widely-connected sets in the bucket-handle continuum | paper | 15 | 56 | 10 | 10 | 9 | 2 | 3 | 22 | partial 1 |
| `malliaris-shelah-2015-cofinality` | Cofinality spectrum theorems in model theory, set theory and general topology | paper | 60 | 201 | 53 | 36 | 4 | 0 | 14 | 94 | good 1, partial 4 |
| `miller-1932` | Concerning biconnected sets | paper | 6 | 31 | 7 | 9 | 0 | 1 | 1 | 13 | partial 1 |
| `miller-1995-descriptive-set-theory-forcing` | Descriptive Set Theory and Forcing: How to Prove Theorems about Borel Sets the Hard Way | lecture-notes | 140 | 336 | 86 | 77 | 8 | 7 | 11 | 147 | partial 10 |
| `misra-1972` | A topological view of P-spaces | paper | 14 | 51 | 9 | 4 | 9 | 0 | 2 | 27 | partial 1 |
| `moore-l-space-problem` | A solution to the L space problem | paper | 20 | 92 | 19 | 28 | 2 | 1 | 9 | 33 | partial 2 |
| `mysior-1981` | A REGULAR SPACE WHICH IS NOT COMPLETELY REGULAR | paper | 2 | 5 | 0 | 1 | 0 | 1 | 0 | 3 | partial 1 |
| `nadler-continuum-theory` | Continuum Theory: An Introduction | book | 328 | 872 | 174 | 132 | 26 | 6 | 16 | 518 | partial 23 |
| `nyikos-2007` | First countable, countably compact, noncompact spaces | paper | 9 | 62 | 11 | 7 | 8 | 4 | 12 | 20 | partial 1 |
| `nyikos-complete-normality-manifolds` | Complete normality and metrization theory of manifolds | paper | 11 | 42 | 7 | 16 | 4 | 1 | 3 | 11 | good 1 |
| `nyikos-soukup-velickovic-1995` | Hereditary normality of γN-spaces | paper | 11 | 49 | 11 | 10 | 1 | 1 | 2 | 24 | partial 1 |
| `pearl-2007-open-problems-ii` | Open Problems in Topology II | book | 721 | 5767 | 1229 | 1329 | 378 | 87 | 1614 | 1130 | good 22, partial 37 |
| `peng-wu-2018-lindelof-group` | A Lindelöf group with non-Lindelöf square | paper | 28 | 78 | 22 | 8 | 2 | 2 | 5 | 39 | partial 2 |
| `rudin-1971-dowker` | A normal space X for which X × I is not normal | paper | 5 | 38 | 6 | 8 | 0 | 3 | 5 | 16 | partial 1 |
| `rudin-1971-dowker-announcement` | A normal space X for which X × I is not normal | paper | 1 | 7 | 2 | 1 | 0 | 2 | 0 | 2 | partial 1 |
| `rudin-1995-biconnected-set` | A biconnected set in the plane | paper | 8 | 26 | 8 | 1 | 0 | 3 | 3 | 11 | partial 1 |
| `simon-1971-rudin` | A note on Rudin's example of Dowker space | paper | 11 | 31 | 5 | 9 | 2 | 7 | 0 | 8 | partial 1 |
| `solomon-1976-scattered` | A scattered space that is not zero-dimensional | paper | 2 | 15 | 3 | 3 | 2 | 2 | 0 | 5 | partial 1 |
| `srivastava-1998-borel-sets` | A Course on Borel Sets | book | 271 | 1052 | 267 | 141 | 84 | 3 | 22 | 535 | good 1, partial 19 |
| `steen-seebach-2e` | Counterexamples in Topology | book | 259 | 947 | 211 | 52 | 264 | 4 | 167 | 249 | good 1, partial 17, poor 1 |
| `stone-1948-products` | PARACOMPACTNESS AND PRODUCT SPACES | paper | 6 | 23 | 7 | 5 | 0 | 1 | 1 | 9 | partial 1 |
| `todorcevic-1989-partition` | Partition Problems in Topology | monograph | 134 | 334 | 70 | 64 | 8 | 21 | 18 | 153 | good 1, partial 8 |
| `tsaban-2011-selection-survey` | Selection principles and special sets of reals | survey | 24 | 202 | 41 | 3 | 0 | 3 | 70 | 85 | partial 2 |
| `van-douwen-1993-anti-hausdorff` | An anti-Hausdorff Fréchet space in which convergent sequences have unique limits | paper | 12 | 62 | 18 | 3 | 4 | 1 | 5 | 31 | partial 1 |
| `van-mill-reed-1990-open-problems` | Open Problems in Topology | problem-collection | 642 | 3547 | 654 | 790 | 178 | 63 | 1254 | 608 | good 7, partial 39 |
| `vaughan-1979` | A COUNTABLY COMPACT, FIRST COUNTABLE, NONNORMAL T2-SPACE | paper | 4 | 16 | 1 | 3 | 5 | 1 | 2 | 4 | partial 1 |
| `willard` | General Topology | book | 63 | 1701 | 376 | 275 | 185 | 18 | 275 | 572 | good 9, partial 28 |
| `younglove-1969-locally-connected-moore` | A locally connected, complete Moore space on which every real-valued continuous function is constant | paper | 4 | 17 | 3 | 1 | 0 | 5 | 1 | 7 | good 1 |
| `zapletal-2008-forcing-idealized` | Forcing Idealized | monograph | 320 | 891 | 218 | 123 | 89 | 21 | 71 | 369 | partial 24 |
<!-- coverage:end -->

---

The index entries were extracted by Claude Haiku, and the tooling written by Claude (Anthropic's AI models), working
under the direction of David R. MacIver, who reviews it and is responsible for it.
