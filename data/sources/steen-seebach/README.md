# Source layer: Steen & Seebach, *Counterexamples in Topology*

This directory is a **source-faithful extraction** from *Counterexamples in
Topology* (bibliographic details in [`../index.yaml`](../index.yaml), id
`steen-seebach`). It records what the book says, including its mistakes, so
that our own canonical database can cite it. It is not where our own
definitions, proofs or corrections go.

What is recorded here is bare fact: names, numbering, page references, and
which space the charts say has which property. Property `summary` fields are
one-sentence definitions written in our own words. Nothing in this directory
should be copied verbatim from the book.

## Files

| File               | Contents                                                     |
| ------------------ | ------------------------------------------------------------ |
| `properties.yaml`  | Index of the properties the book studies                     |
| `spaces.yaml`      | Index of the numbered example spaces                         |
| `charts.yaml`      | Metadata for each reference chart                            |
| `charts/<id>.csv`  | One wide CSV per chart (`space,<property-id>,...`)            |
| `transcription/`   | Raw chart readings and adjudications (audit trail, see below) |

Chart cells are exactly one of `1` (has the property), `0` (does not), `-`
(ASCII hyphen for the book's printed dash: inapplicable), empty (blank in the
book: not discussed/determined), or `?` (printed in the book but unreadable
or missing in our scan). `?` records a limitation of our copy, not of the
book. Column headers as printed are recorded per chart in `charts.yaml`
(`columns: [{property, label}]`), since the special charts label some
properties differently from the General Reference Chart. A chart marked
`complete: true` has a row for every example, including all-blank rows.

The schemas are documented in the header comment of each YAML file and in the
project `CLAUDE.md`. Check with:

```sh
uv run python -m topology_by_example.check --source steen-seebach
```

## Provenance and method

Our copy (in `references/`) is the 1970 first edition (Holt, Rinehart and
Winston). It is a scan with no text layer, so everything is read from page
images. How `properties.yaml` and `spaces.yaml` were compiled is described in
their header comments. The rest of this section covers the charts.

### Charts

The seven reference charts occupy PDF pages 88-96 (printed pp. 163-179): the
six special charts (Tables I-VI, pp. 163-169) and the General Reference Chart
(pp. 170-179, five two-page spreads; on each spread both pages carry the same
block of examples, the left page the first 30 columns and the example numbers,
the right page the other 31). Every chart cell was read twice, independently:

* **Reading A** (vision): the page halves were deskewed and a cell grid was
  fitted (`tools/chart_images.py prepare`); the halves were cut into strips of
  about 12 rows by 15 columns with the grid drawn on, and each strip was
  transcribed by eye.
* **Reading B** (template matching, `tools/chart_images.py classify`): each
  cell was cut from its grid box and classified as `1`/`0`/dash/blank by
  normalised correlation against templates taken from unambiguous cells.

The two readings agreed on 11,058 of 11,207 cells (98.7%); all six special
charts agreed completely except one cell. The 149 disagreements (5 between two
different marks, 19 blank against a mark, 125 where one reading was `?`) were
all in the General Reference Chart and all but seven in its gutter columns.
Every disagreement was adjudicated by re-reading the page blind (enlarged
crops with neighbouring rows and columns, without seeing either reading), and
so were the cells where the readings agreed but a reader had flagged low
confidence, together with the whole of every damaged gutter column (Count.
Chain Cond. and Paracompact on the left pages; Metacompact, Count.
Paracompact and Count. Metacompact on the right pages). Each decision is
recorded with a note in `transcription/adjudications.csv`. Outcome of the 149
disagreements: reading A was confirmed in 123 cases and reading B in 22; in 4
the answer was neither (see below); 28 ended as `?`. In the agreed cells
re-examined, 22 cells that both readers had left as `?` were resolved (14
blank, 8 marks).

Where the two readings agreed, a random blind re-read of 152 cells
(stratified over all page halves, with extra cells from the columns next to
the gutter) found **no errors** (0/152). The 551 agreed cells inside the
damaged gutter columns, all re-read, also contained no wrong marks.

The main sources of reader error were: reading B's grid boxes drifting off the
printed columns near the binding (the page curves into the gutter, so the
last columns of a left page are compressed and shifted in the lower rows;
B then reports a blank, or assigns a neighbouring column's glyph); and reading
A giving definite marks to blotted or half-hidden glyphs that we judged
unidentifiable (21 cells, now `?`).

Two places where the tool's crops lost part of the page were found during
adjudication and read from the source image directly:

* PDF 95 (printed p. 177): the bottom of the Metacompact column (examples
  113-130) lies left of the line used to split the spread, so the reading
  strips cut it off. It is cleanly legible in the source; examples 123 and
  128-130 are `1`, which both readings had missed.
* PDF 94 (printed p. 175): the Metacompact column, treated by the tool as
  absent, is visible for examples 78-94 (the binding hides less of the page
  towards the bottom); the cells there are read (some are blots, `?`). Above
  example 78 the column, including its header, is lost in the binding fold.

Conventions for damaged cells: a definite mark is recorded only when the glyph
is identifiable; a filled blob or a glyph fused with the gutter shadow is `?`;
a cell hidden by the shadow is `?` even if the rest of its row is blank,
except in the examples the book leaves entirely blank on both pages of the
spread (5, 7, 12, 16, 32-34, 37, 39, 44, 49, 110, 124, 133, 134, 137, 138),
where the hidden cell is recorded blank. No cell was decided from topology,
implications between properties or the other charts.

**Verification of the adjudicated cells.** Since each of the 298 adjudicated
cells rested on a single adjudicator, all of them were read again by a second,
independent reader, blind to both readings and to the adjudicated value
(column strips of the deskewed page with the target cells marked, plus
enlarged crops). The readings are in `transcription/verification.csv`. They
matched the adjudicated value in 291 of 298 cells (97.7%); none of the seven
differences was between two definite marks. On a second, closer look at the
seven: in five the verifier's first reading was wrong or no more defensible
than the adjudicated one (two blotted gutter glyphs and one blot the verifier
had read as `1`, a cell the verifier had thought hidden that is in fact
visible and empty, a partly hidden `1` whose base serif is visible) and the
adjudicated value stands; one 4-pixel speck was left blank as adjudicated;
and one cell was changed: example 95, Metacompact, p. 177, from `?` to `1`
(the glyph is clear of the shadow, and the column's fully visible `0`s at the
same position are much wider). The verifier's notes on which definite marks are
borderline are in the `note` column of `verification.csv`.

Final values are produced by `tools/assemble_charts.py` (stdlib only): the
agreed value of both readings, or the adjudicated value. **Chart cells change
only through `transcription/adjudications.csv`** (a row with the new `final`
and a note saying why) followed by a rebuild, and only on the evidence of the
page image; `charts/*.csv` is never edited by hand. It refuses to run if
a disagreement lacks an adjudication or an adjudication is stale. Rebuild with

```sh
uv run tools/assemble_charts.py          # writes charts/<id>.csv
uv run tools/assemble_charts.py --check  # verify charts/ is up to date
```

### `transcription/`

| File                    | Contents                                                        |
| ----------------------- | --------------------------------------------------------------- |
| `vision/<key>.csv`      | Reading A, one wide CSV per page half                           |
| `cv/<key>.csv`          | Reading B, same shape                                           |
| `vision-uncertain.txt`  | Reading A's notes on its judgement calls, per strip             |
| `adjudications.csv`     | `chart,pdf_page,half,space,property,vision,cv,final,note`       |
| `audit.csv`             | The 152 agreed cells re-read blind, with the re-read value      |
| `verification.csv`      | `chart,pdf_page,half,space,property,reading,note`: the second, blind reading of every adjudicated cell |

`<key>` is `<chart>-pNNN-<L|R>` with NNN the **PDF** page (printed page =
2·NNN − 14 for L, 2·NNN − 13 for R). The page-half CSVs have the same cell
alphabet as the charts. In `vision/`, the Metacompact column of PDF 94 R and
96 R is written as `?` throughout because the tool did not give it to the
readers (it was believed absent).

### Remaining `?` cells

All 117 are in the General Reference Chart; the special charts have none.

| Printed page (PDF) | Column            | `?` | Examples                                       | Reason                                   |
| ------------------ | ----------------- | --- | ---------------------------------------------- | ---------------------------------------- |
| 170 (92 L)         | Paracompact       | 1   | 10                                             | solid blot                               |
| 171 (92 R)         | Arc Connected     | 1   | 4                                              | only a small dot of ink in the cell      |
| 172 (93 L)         | Paracompact       | 6   | 23-26, 42, 45                                  | fused with the gutter shadow / blots     |
| 173 (93 R)         | Metacompact       | 21  | 23-31, 35, 36, 38, 40-43, 45, 47, 50, 52, 57   | inside or fused with the gutter shadow   |
| 174 (94 L)         | Paracompact       | 18  | 59-69, 72, 74-79                               | smeared blots in the gutter              |
| 175 (94 R)         | Metacompact       | 24  | 59-78, 82, 84, 88, 90                          | lost in the binding fold (59-77); blots  |
| 175 (94 R)         | Count. Paracompact| 5   | 59-61, 63, 64                                  | blots                                    |
| 176 (95 L)         | Paracompact       | 32  | 95-98, 100-108, 111-123, 125-130               | half or wholly hidden by gutter shadow   |
| 179 (96 R)         | Metacompact       | 9   | 131, 132, 135, 136, 139-143                    | column not in the scan (binding)         |

`uv run python -m topology_by_example.check --fill-in` lists the 27 cells
where another chart gives a definite value for a `?` or blank cell here; they
are deliberately not filled in.

## Inconsistencies in the source

Cells where two charts give different definite values for the same example
and property. Both cells were re-read on the page and both readings are as
printed, so the data keeps both.

* Example 35, Second Countable: General Reference Chart (p. 172) prints `0`;
  Metrizability Chart (Table VI, p. 169) prints `1`.
* Example 141, Paracompact: General Reference Chart (p. 178) prints `1`;
  Metrizability Chart (Table VI, p. 169) prints `0`.

## Errata

The two cross-chart inconsistencies above are the only internal
inconsistencies found between the charts so far; which value is correct has
not yet been investigated. Further errata (chart cells contradicting the
text, etc.) go here, one bullet per erratum, with the location
(page/example/chart) and a short description.
