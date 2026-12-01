# Source layer: Steen & Seebach, *Counterexamples in Topology*, second edition

This directory is a **source-faithful extraction** from the second edition of
*Counterexamples in Topology* (bibliographic details in
[`../index.yaml`](../index.yaml), id `steen-seebach-2e`). It records what the
book says, including its mistakes, so that our own canonical database can cite it. It is
not where our own definitions, proofs or corrections go.

What is recorded here is bare fact: names, numbering, page references, and
which space the charts say has which property. Property `summary` fields are
one-sentence definitions written in our own words. Nothing in this directory
should be copied verbatim from the book.

This is the only edition of the book the project uses.

## Files

| File               | Contents                                                      |
| ------------------ | ------------------------------------------------------------- |
| `properties.yaml`  | Index of the properties the book studies                      |
| `spaces.yaml`      | Index of the numbered example spaces                          |
| `charts.yaml`      | Metadata for each reference chart                             |
| `charts/<id>.csv`  | One wide CSV per chart (`space,<property-id>,...`)             |
| `transcription/`   | Raw chart readings and adjudications (audit trail, see below) |

Chart cells are exactly one of `1` (has the property), `0` (does not), `-`
(ASCII hyphen for the book's printed dash: inapplicable), empty (blank in the
book: not discussed/determined), or `?` (printed in the book but unreadable in
our scan). Column headers as printed are recorded per chart in `charts.yaml`.
The General Reference Chart is `complete: true` (a row for every example,
including all-blank rows).

Check with:

```sh
uv run python -m topology_by_example.check --source steen-seebach-2e
```

## Provenance and method

Our copy is a PDF of the Dover 1995 reprint of the 1978 Springer-Verlag
second edition: single pages scanned cleanly at 600 ppi, with an OCR text
layer. Printed page = PDF page − 15. How
`properties.yaml` and `spaces.yaml` were compiled is described in their
header comments. The rest of this section covers the charts.

### Charts

The seven reference charts occupy PDF pages 202-218 (printed pp. 187-203):
the six special charts (Tables I-VI, pp. 187-193; Table II runs over
pp. 188-189) and the General Reference Chart (pp. 194-203, five two-page
spreads; on each spread both pages carry the same block of examples, the left
page the example numbers and the first 30 columns, the right page the other
31 columns and no example numbers). Nothing is lost in a binding gutter. The
method:

* **Page preparation** (`tools/chart_images_2e.py prepare`): each page is
  deskewed and a cell grid is fitted (row and column lattices from the glyph
  positions; example numbers checked by OCR on the left/special pages).
  Right-hand General Reference Chart pages have no example numbers; their rows
  are assigned from the fitted row lattice, which has the same number of rows
  as the facing page.
* **Reading A** (vision): each page was cut into strips of 6-12 rows by
  9-16 columns with the grid drawn on, and each of the 72 strips was
  transcribed by eye (five independent readers). The strips were merged per
  page; they tile every page exactly (no gaps, overlaps or conflicts).
* **Reading B** (`tools/chart_images_2e.py classify`): every cell was
  classified as `1`/`0`/dash/blank by normalised correlation against
  templates, with a confidence score. Two cells judged damaged by eye during
  page preparation were forced to `?`.

**Agreement.** The two readings agreed on 11,206 of 11,207 cells (99.99%).
Every page agreed completely except PDF 213 (printed p. 198), where they
differed in one cell (example 82, σ-Locally Compact: A `0`, B `?`).

**Adjudication** (`transcription/adjudications.csv`). The differing cell and
every cell either reader had flagged were re-examined on enlarged crops of the
deskewed page showing the cell with its neighbours, read blind before being
compared with the readings: the classifier's low-confidence cells (examples 61
Separable and 54 Weakly Countably Compact), the two damaged glyphs (examples
81 and 82, σ-Locally Compact, p. 198), and the six cells on which the vision
readers left notes. All agreed cells were confirmed. The one difference was
resolved in favour of reading A (`0`, borderline: see below); reading B's `?`
there was forced by the damage flag. In addition, the 115 further cells the
classifier scored below 0.9 confidence (almost all broken or notched `0`s
whose runner-up was a dash) were all looked at; every one agreed with both
readings and none needed a record.

**Audit** (`transcription/audit.csv`). A stratified random sample of 234
agreed cells (12-20 per page on all 17 pages, including two cells from each
of the sparse rows 92, 109, 131, 133, 142 and 143 on every page where they
appear, and all five right-hand General Reference Chart pages) was re-read
blind from crops. **No errors** were found (0/234; 111 `0`, 95 `1`,
26 blank, 2 dash).

**Row alignment of the right-hand general pages.** Since right-hand pages
carry no example numbers, the row assignment was checked independently of the
tool, on the raw (not deskewed) page images: for every spread, the facing
pages were viewed side by side and printed rows counted from the top rule,
from the bottom rule, and from blank-row gaps that also appear on the left
page (examples 5, 7, 12, 16; 32-34, 37, 39, 44, 49; 110, 124; 134, 137, 138),
or from distinctive partial-blank rows on p. 199 (65, 77, 85, 88, 91, 92). For
5-7 rows per spread (top, middle, bottom: 1, 4, 10, 13, 22; 23, 27, 42, 45,
54, 58; 59, 62, 65, 77, 92, 94; 95, 103, 109, 112, 121, 125, 130; 131, 133,
135, 139, 142, 143), the first eight right-page columns read from the raw
image matched the assembled chart row exactly.

No cell was decided from topology, implications between properties, the
other charts, or any other source.

Final values are produced by `tools/assemble_charts.py --source
steen-seebach-2e` (stdlib only): the agreed value of both readings, or the
adjudicated value. **Chart cells change only through
`transcription/adjudications.csv`** (a row with the new `final` and a note
saying why) followed by a rebuild, and only on the evidence of the page image;
`charts/*.csv` is never edited by hand. The script refuses to run if a
disagreement lacks an adjudication or an adjudication is stale. Rebuild with

```sh
uv run tools/assemble_charts.py --source steen-seebach-2e          # writes charts/<id>.csv
uv run tools/assemble_charts.py --source steen-seebach-2e --check  # verify charts/ is up to date
```

### `transcription/`

| File                    | Contents                                                     |
| ----------------------- | ------------------------------------------------------------ |
| `vision/<key>.csv`      | Reading A, one wide CSV per page (strips merged)             |
| `cv/<key>.csv`          | Reading B, same shape                                        |
| `vision-uncertain.txt`  | Reading A's notes on its judgement calls, per strip          |
| `adjudications.csv`     | `chart,pdf_page,space,property,vision,cv,final,note`         |
| `audit.csv`             | `chart,pdf_page,space,property,agreed,blind_reread`: the 234 agreed cells re-read blind |

`<key>` is `<chart>-pNNN` with NNN the **PDF** page (printed page = NNN − 15).
The page CSVs have the same cell alphabet as the charts.

### Remaining `?` cells

One, in the General Reference Chart:

| Printed page (PDF) | Column             | Example | Reason                                                        |
| ------------------ | ------------------ | ------- | ------------------------------------------------------------- |
| 198 (213)          | σ-Locally Compact  | 81      | damaged glyph: strokes that match neither `0`, `1` nor a dash |

The neighbouring cell below (example 82, same column) is also damaged: only
the left side of the bowl and a speck survive. It is recorded as `0` because
the surviving stroke is a curved arc at the position and height of the left
side of the `0`s directly below it, and only a `0` has a curved stroke; this
is the one borderline reading in the layer.

`uv run python -m topology_by_example.check --source steen-seebach-2e
--fill-in` reports no fill-in candidates.

## Inconsistencies in the source

Cells where two charts give different definite values for the same example
and property. Both cells of each pair were re-read on the page (with the
printed example number and column header in view), and both readings are as
printed, so the data keeps both.

* Example 35, Second Countable: General Reference Chart (p. 196) prints `0`;
  Metrizability Chart (Table VI, p. 193) prints `1`.
* Example 101, T₅: General Reference Chart (p. 200) prints `0`; Separation
  Axiom Chart (Table I, p. 187) prints `1`.
* Example 101, Completely Normal: General Reference Chart (p. 200) prints
  `0`; Separation Axiom Chart (Table I, p. 187) prints `1`.
* Example 103, Countable Chain Condition: General Reference Chart (p. 200)
  prints `1`; Compactness Chart (Table II, p. 189) prints a dash.
* Example 141, Paracompact: General Reference Chart (p. 202) prints `1`;
  Metrizability Chart (Table VI, p. 193) prints `0`.

## Errata

- **Example 90, General Reference Chart, pp. 198–199.** The chart marks
  countable compactness, sequential compactness, weak countable compactness
  and countable paracompactness positively. A single quadrant is a closed
  embedded deleted Tychonoff plank. Its right edge is a closed copy of the
  discrete natural numbers, which rules out the first three properties.
  Countable paracompactness is inherited by closed subspaces and already
  fails on the deleted plank.

The cross-chart inconsistencies above are the only internal inconsistencies
found between the charts so far; which value is correct has not yet been
investigated. Further errata (chart cells contradicting the text, etc.) go
here, one bullet per erratum, with the location (page/example/chart) and a
short description.

- **Examples 116–118, item 4, p. 138 (text).** The point to which no path from $(0, 0)$ can be
  joined is printed as $(4\pi, 0)$, which is not on the topologist's sine curve; presumably
  $(1/(4\pi), 0)$ is meant (checked on the page image, PDF p. 153).
- **Example 24, countable chain condition (charts).** Marked as satisfied; the uncountable Fort
  space has uncountably many isolated points, so it fails. The text does not discuss it. Pinned in
  `data/crosswalks/content--sources/differences.yaml`.
- **Example 62, second category (charts).** Marked as failing; the double pointed reals (the real
  line times a two-point indiscrete space) are of second category. Pinned likewise.
- **Example 119, weakly locally compact, locally relatively compact, σ-locally compact (charts).**
  Marked as satisfied; the infinite broom is not locally compact at its vertex. The text does not
  discuss local compactness. Pinned likewise.
- **Example 63, locally connected (charts).** Marked as satisfied; the countable complement extension
  topology is not locally connected at $0$ (a countable set accumulating at $0$ is closed). Pinned likewise.
- **Example 80, T₂½ (charts).** Marked as satisfied in both charts; the Arens square is not Urysohn
  (two rational points at height $\tfrac12$ have no neighbourhoods with disjoint closures). Pinned likewise.
- **Example 81, semiregular (charts).** Marked as failing; the text (item 1, p. 100) says the simplified
  Arens square is semiregular, and it is. Pinned likewise.
- **Example 115, weakly locally compact, locally relatively compact, σ-locally compact (charts).** Marked
  as failing; the nested rectangles are closed in the plane, hence locally compact. Pinned likewise.
- **Example 121, completely normal (charts).** Marked as satisfied; the integer broom is not completely
  normal (checked on the page image, p. 200; π-Base S000118 has the same value). Pinned likewise.
- **Examples 122 and 123, weakly locally compact, locally relatively compact, σ-locally compact
  (charts).** Marked as satisfied; the nested angles are not locally compact at their vertex, nor the
  infinite cage at $(0, 5/2, 0)$. Pinned likewise.
- **Examples 101 (completely normal) and 141 (paracompact): the charts disagree.** The Alexandroff
  square is not completely normal; the radial interval topology is paracompact. Pinned likewise.

- **Example 11, fully T₄ (General Reference Chart, p. 195).** The printed entry is
  `0`, confirmed by visual reinspection. Every open cover of Sierpiński space
  contains the whole space, which alone is an open point-star refinement, so
  the space is fully T₄. Its fully-normal entry remains false because it is
  not T₁. The imported chart preserves the printed entry; the difference is
  pinned in `data/crosswalks/content--sources/differences.yaml`.

- **Examples 15 and 17, σ-locally finite base (General Reference Chart, p. 195).**
  Both printed entries are `1`, confirmed visually. These compact spaces are
  not second countable; a countably compact space with such a base is second
  countable, so both entries are false.
- **Examples 35 and 99, σ-locally finite base (General Reference Chart,
  pp. 197 and 201; also Example 35 in the Metrizability Chart, p. 193).**
  The printed entries are `1`, confirmed visually. Both one-point
  compactifications fail first countability, which a sigma-locally finite
  base implies. The source definition agrees with this implication.
  These differences are pinned; the imported charts retain the printed marks.

- **Example 73, arc connected (item 3, p. 92, and General Reference Chart,
  p. 199).** The text concludes that the two overlapping copies of the unit
  interval form an arc connected space, and the chart prints 1. An
  injective path between the doubled right endpoints would have to visit
  an ordinary point at its midpoint. The intermediate value theorem for the
  real coordinate then forces it to repeat every point strictly between
  that coordinate and 1. The telophase space is path connected and locally
  arc connected.

- **Example 68, countably metacompact (General Reference Chart, p. 199).**
  The chart prints 0. The irrationals form a closed discrete subspace of the
  pointed rational extension of the real line, with countable complement.
  Consequently every open set is a countable union of closed sets, and the
  space is countably metacompact.

- **Examples 126–127, item 1, p. 144.** In Roy's lattice the complement of a
  singleton on an even line is open and contains each adjacent odd line.
  Thus an open set containing an odd line need not contain a whole adjacent
  even line. The connectedness conclusion in item 2 still follows: a clopen
  set meeting any line meets the next, since the neighbourhoods of those
  lines share the dense horizontal coordinates of an even line over
  overlapping intervals.
  The displayed tails at the ideal point also need to include that point
  itself, as the neighbourhood description and diagram indicate.

- **Example 143, perfect normality and cardinality at most $2^{\mathfrak c}$
  (General Reference Chart, pp. 202–203).** Both printed entries are `0`,
  confirmed visually. The principal evaluations form a closed discrete set.
  For each natural number $n$, the finite-support vectors with at most $n$
  nonzero coordinates form another closed discrete set. These sets cover the
  space, so every subset is F-sigma and G-delta; inherited normality makes
  Michael's subspace perfectly normal. The finite subsets of the coordinate
  set have cardinality $2^{\mathfrak c}$, and singleton supports give the
  matching lower bound. Adding the principal evaluations does not increase
  that cardinality. The imported charts retain their printed marks.

- **Example 110, item 6, p. 132 (text).** The final equality identifying the
  inverse image of every zero-set under the extension with its membership
  closed set is false. For the discrete naturals, take the map into $[0,1]$
  given by $f(n)=1/(n+1)$ and the zero-set $A=\{0\}$. Then $f^{-1}(A)$ is empty,
  but the continuous extension has value zero at every free ultrafilter.
  The claimed equality therefore has a nonempty left side and an empty right
  side. The continuous-extension conclusion itself remains valid; its proof
  needs a different continuity argument. Formal counterexample:
  `StoneCechConstruction.exists_zeroSet_inverseImage_failure` in
  `Theorems/StoneCechZeroSetCounterexample.lean`. See the text-discrepancy
  annotation in `data/crosswalks/content--sources/differences.yaml`.
