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

## Coverage

<!-- coverage:start -->
| source | title | kind | pages | items | definition | theorem | example | construction | problem | other | text quality (chunks) |
|---|---|---|---|---|---|---|---|---|---|---|---|
| (none yet) | | | | | | | | | | | |
<!-- coverage:end -->

---

The index entries were extracted by Claude Haiku, and the tooling written by Claude (Anthropic's AI models), working
under the direction of David R. MacIver, who reviews it and is responsible for it.
