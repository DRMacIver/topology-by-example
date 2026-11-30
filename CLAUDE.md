# Topology by Example: project guide

## Aim

A formalized, modernized and expanded version of Steen & Seebach's
*Counterexamples in Topology*, for eventual online publication. The goal is a
"complete theory" of topology over a set of binary properties: for every
partial true/false assignment to those properties, either an example space
realising it or a proof that none exists. Later, the same for cardinal
invariants (each invariant a gives the property "a is countable"; each pair
a, b gives the properties a<b, a=b, a>b).

## AI authorship

This project is primarily AI-authored: it is written by Claude, Anthropic's AI model,
working under the direction of David R. MacIver, who reviews it and is responsible for it.

- **Lean file headers** follow Mathlib's observed practice. `Authors:` names the responsible
  human only (`Authors: David R. MacIver`). Do not add Claude, Anthropic or any AI system to
  `Authors:` or `Copyright`, and do not "fix" existing headers to include one. The AI
  disclosure goes in the module docstring, as a final paragraph: "This file was written by
  Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it
  and is responsible for it." Library-root import files (`lean/TopologyByExample.lean`), like
  `Mathlib.lean`, have no header. The generators write the same header into the generated Lean
  files, whose docstrings say instead that the generator was written by Claude under his direction.
  A file adapted from someone else's code keeps the original copyright and authors in its header
  as well (the Sorgenfrey files, adapted from Mathlib; see `LICENSING.md`).
- **Upstream contributions** are submitted by the owner, never by an agent. None is planned at
  present (the owner wants to talk to the Lean community first); the rules below say how one
  would be made.
  - **Mathlib:** the PR description must say which AI tools were used and how. Add the
    `LLM-generated` label (by commenting `LLM-generated`) if the PR contains substantial
    generated code. The submitter must understand every line and be able to justify every
    design decision without AI. GitHub and Zulip comments must be written by the human, not by
    an LLM. Mathlib's reviewers close low-quality LLM PRs without comment, so discuss on Zulip
    first.
  - **pi-Base:** unedited AI output is closed without review. A human who understands the
    change must vouch for it (see `data/sources/pi-base/README.md`).
- Git commits made by agents carry the `Co-Authored-By` trailer given in the session
  instructions.

## Working structure (always)

- The main Claude session is for **coordinating and planning only**. All
  actual work (reading references, extracting data, writing code, running
  checks) is delegated to subagents.
- Subagents must always run on **opus or a smaller model**. Always set the
  model explicitly; never let a subagent inherit a larger model. Never use
  forked agents.

## References policy

- `references/` holds the owner's copies of the books and papers in the table below
  (*Counterexamples in Topology*, Engelking, the *Encyclopedia of General Topology*, the
  *Handbook of Set-Theoretic Topology*, Willard and Mysior's paper).
- **Only the second edition of *Counterexamples in Topology* is used**: the Dover
  reprint of the 1978 Springer edition (source id `steen-seebach-2e`). An earlier extraction of
  the 1970 first edition, from a much poorer scan, was deliberately removed as superseded; do not
  recreate it (the first-edition scan is not used). Consult the references as much as needed
  and cite them where appropriate (bibliography: `data/sources/index.yaml`).
- **Never copy them verbatim into our output.** Definitions, descriptions and
  proofs are written in our own words. Bare facts (names, numbering, page
  numbers, which space has which property) are fine to record.
- `references/` and `work/` stay out of git.

### The reference copies

Files in `references/` (never modify). Tracked files name each copy only by its source id; the local file name for
each id is listed in `work/refs/FILES.md` (untracked; never copy those file names into tracked files). "Text cache" lives under `work/refs/<id>/` (gitignored; regenerate with
`pdftotext -layout -f N -l N` if absent); where a cache has a `README.md`, it has the full page map, contents map and a
per-book note on conventions. Read those READMEs before quoting definitions: **the books bundle separation axioms
differently, per book/article/chapter** (summaries below and in the READMEs).

| id | what | copy | text layer | page offset (printed = PDF + k) | cache / contents map |
|---|---|---|---|---|---|
| `steen-seebach-2e` | *Counterexamples in Topology*, 2nd ed. (Dover 1995 reprint of Springer 1978) | PDF scan, 600 ppi | yes, OCR (spot-checked at PDF 40; not otherwise evaluated) | k = -15 (main matter) | `work/refs/steen-seebach-2e-text/` (text per page); chart images in `work/steen-seebach-2e/` |
| `engelking` | Engelking, *General Topology*, rev. ed. 1989 (Heldermann) | PDF scan | no (no text at PDF 50) | k = -6 | - |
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
- Handbook: per chapter. Hodel (ch1): compact spaces are Hausdorff, T3 = T1 + regular; Burke (ch9): "space" = Hausdorff;
  Gruenhage (ch10): regular T1; van Mill (ch11): Tychonoff; Vaughan (ch12): T3 (regular T2); Nyikos (ch14): regular T2;
  Przymusinski (ch18): completely regular; Comfort (ch24): Tychonoff; Roitman (7) and Gardner-Pfeffer (22): Hausdorff.
- Scratch page images and transcription working files live under `work/` (gitignored).

## Tools

Standalone PEP 723 scripts in `tools/`, run with `uv run tools/<script>.py`:

- `chart_images_2e.py [--pdf PATH]`: reads the `steen-seebach-2e` PDF (default path in the
  script; see `work/refs/FILES.md`). `prepare` extracts and deskews the chart pages,
  fits cell grids and cuts strips into `work/<source>/charts/` (needs
  poppler's `pdfimages`). `crop <chart> <space> <property>` crops one cell
  with context for re-examination. `classify` produces the template-matching
  reading.
- `assemble_charts.py [--source ID] [--check]` (default `steen-seebach-2e`):
  deterministically rebuilds `data/sources/<ID>/charts/*.csv` from
  `transcription/`. `--check` only verifies that they are up to date (the
  test suite runs it for every source with `transcription/`).
- `import_pibase.py [--clone work/pi-base/data] [--out data/sources/pi-base]
  [--import-date D] [--check]`: deterministically converts a local clone of
  `pi-base/data` (at its checked-out commit) into the `pi-base` layer. It only
  parses the clone and never executes anything from it. Refresh procedure:
  `data/sources/pi-base/README.md`.
- `gen_mathlib_crosswalk_check.py [--check]` and `gen_content_check.py [--check]`: generate
  (or verify) the Lean checks of the Mathlib crosswalk and of `content/` (see below).
- `new_space.py <id> --name "…" [--pibase S…] [--book N] [--lean-type "…"] [--construction "op(a, b)"]`,
  then `new_space.py <id> --check` and `--promote`: prepare a new space in `staging/spaces/<id>/` (outside
  `content/`, so the shared check passes meanwhile) with a Lean stub in `lean/TopologyByExample/Wip/`, check it
  on a copy of `content/`, and `git mv` it into `content/spaces/` when complete (`topology_by_example.staging`;
  workflow in `content/README.md`, "Adding a space"). `--family F --hypothesis c,d --witness X=… --example "…"` scaffolds a
  member of a family; `<id> --new-family --name "…"` a new family in `staging/families/<id>/`, which moves into
  `content/families/` with its first member.

## Data layout

```
data/sources/
  index.yaml                 bibliography: id, kind, authors, title, edition, year, publisher, isbn, notes
  pi-base/                   pinned snapshot of pi-Base (kind pi-base; see below)
  steen-seebach-2e/          Counterexamples in Topology, 2nd ed. (1978):
    README.md                provenance/method and errata
    properties.yaml          properties the book studies
    spaces.yaml              the book's numbered example spaces
    charts.yaml              metadata for each reference chart
    charts/<chart-id>.csv    one wide CSV per chart (GENERATED; see below)
    known_inconsistencies.yaml   optional: cross-chart disagreements in the print
    transcription/
      vision/<key>.csv       reading A (vision transcription), one per page
      cv/<key>.csv           reading B (template matching), same shape
      adjudications.csv      chart,pdf_page,space,property,vision,cv,final,note
      audit.csv              blind re-reads of sampled agreed cells
      vision-uncertain.txt   the vision readers' judgement-call notes
data/crosswalks/
  steen-seebach--pi-base/    the book mapped to pi-Base; pinned disagreements (see below)
  steen-seebach--mathlib/    the book mapped to Mathlib, checked by `lake build` (see below)
  content--sources/          differences.yaml: pinned differences between content/ and the sources
```

`<key>` is `<chart>-pNNN` (NNN = PDF page).

### Source kinds

Every `index.yaml` entry has a `kind`. `charts` layers are book chart layers
(currently only `steen-seebach-2e`; the chart loader, validator, check/export/compare CLIs and chart tests only
accept these). `pi-base` is the pi-Base snapshot. `reference` entries are
catalogued books with no layer directory. `sources.validate_index` (run by the
tests) checks that every directory under `data/sources/` has an entry of a layer
kind.

### The pi-Base layer

`data/sources/pi-base/` is a pinned snapshot of <https://github.com/pi-base/data>
(commit and counts in `snapshot.yaml`), generated by `tools/import_pibase.py`
and **never edited by hand**. The files are `properties.yaml`, `spaces.yaml`,
`theorems.yaml` and `traits.yaml`, one record per id, with the full upstream
text. `topology_by_example.pibase` loads and validates it. Its deduction engine
is equivalent to upstream's: forward chaining with contrapositives, giving a
derivation per value and detecting contradictions, plus `refute(literals)`.
Upstream stores only asserted traits.

**Licence difference:** pi-Base is CC BY 4.0, so its text may be reproduced and
quoted **with attribution** (`data/sources/pi-base/NOTICE.md`). The books may
never be copied verbatim. Any contribution upstream (issues, PRs) needs the
owner's own review and submission: pi-Base's AI policy closes unedited AI
output.

### Crosswalk and comparison

`data/crosswalks/steen-seebach--pi-base/` is our own work, not a source:
- `spaces.yaml` maps each book example to pi-Base spaces. Families list every
  instance; `uncertain` rows are never compared by default; upstream errors we
  rely on correcting are recorded as `upstream_corrections`.
- `properties.yaml` maps each book property id **by concept** to
  a conjunction of pi-Base literals, with name-trap warnings.
- `disagreements.yaml` is pinned, generated output.

`topology_by_example.crosswalk` validates the crosswalk.

The crosswalk directory names name the book; both crosswalks are of the second edition.

`data/crosswalks/steen-seebach--mathlib/` maps the book to Mathlib at the pinned commit
(`snapshot.yaml`). For each book property id it records the relation, the declarations, a
Lean `expression`, `variants` and `warnings`. It also records the implications Mathlib proves
(`implications.yaml`, plus `missing`) and the examples Mathlib constructs (`spaces.yaml`).
**The YAML is the source of truth and `lake build` is its check.**
`uv run tools/gen_mathlib_crosswalk_check.py` validates the YAML (via
`topology_by_example.mathlib_crosswalk`) and generates
`lean/TopologyByExample/Crosswalk/MathlibCheck.lean`. That file asserts each declaration's kind
and module, elaborates each expression and proves each implication and fact. Edit the YAML,
regenerate, then run `lake build` until it passes. Never edit the generated file.
`tests/test_mathlib_crosswalk_data.py` fails if the generated file is stale, and checks the
Counterexamples-library declarations textually. pytest never runs `lake`. See the crosswalk's
README.
`python -m topology_by_example.compare_pibase` compares the book's merged claims
with pi-Base values (asserted or deduced, with derivations). It counts
agreements, disagreements, fills, dashes and book conflicts, and flags family
instances that differ. `--write-disagreements` re-pins the disagreements,
keeping our `status`/`note`. The data-integrity tests fail when the computed
set differs from the pinned one.

### The book layer

A chart layer records only its own print. It is **never patched from another
source**.

### Chart transcription rule

A chart cell's final value is the adjudicated value if `adjudications.csv`
has a row for it, else the value both readings agree on.
`assemble_charts.py` refuses to run if any differing cell is unadjudicated
or any adjudication is stale. To change a chart cell, add or change a row in
`adjudications.csv` (with a note) and re-run `uv run tools/assemble_charts.py`.
**Never edit `charts/*.csv` by hand.** Change a cell only on the evidence of
the page image. Never change one to make charts agree with each other or
with mathematical expectation. Record suspected book errors in the source
README's errata section instead.

Source layers record what the book says, mistakes included (note mistakes in
the layer's README errata section). Our own canonical database (our own
definitions, proofs, new spaces) is the separate `content/` layer, which cites the
source layers (see "The canonical layer" below).

### Schemas

All ids are unique kebab-case slugs (`^[a-z0-9]+(-[a-z0-9]+)*$`), e.g. `t2`,
`sigma-compact`. Page numbers are printed page numbers (ints). The YAML files
carry the same schema in their header comments.

- `index.yaml` (bibliography): list of `{id, authors, title, edition, year,
  publisher, isbn, notes, ...}`; extra fields are allowed. Every source
  directory must have an entry whose `id` is the directory name.
- `properties.yaml`: list of `{id, name, aliases: [..], defined: {section:
  str, page: int} | null, summary, notes?}`. `name` is as the book names it;
  `summary` is a one-sentence definition **in our own words**. Which charts a
  property appears in is derived from `charts.yaml`
  (`Source.charts_for_property()`), not recorded here.
- `spaces.yaml`: list of `{number: int, id, name, page: int, notes?}`, in the
  book's order; `number` is the book's example number (plain ints 1–143).
- `charts.yaml`: list of `{id, title, pages: [int], file, columns: [{property,
  label}], complete?: bool, page_layout?: [...], notes?}`.
  - `file` is relative to the source dir.
  - `columns` gives each column's property id and its header text **as
    printed in that chart** (labels may differ between charts). The property
    ids must equal the CSV header after its first column, exactly and in
    order.
  - `complete: true` (default false) means the CSV has exactly one row for
    every space in `spaces.yaml`; rows the book leaves blank are kept as rows
    of empty cells.
  - `page_layout` (optional provenance aid): `[{page, rows: [first_space,
    last_space], columns: [first_property, last_property]}]`; pages must be
    among `pages`, spaces must exist, properties must be columns of the chart.
- Chart CSVs: header `space,<property-id>,...`; first column is the space
  number; one row per space in the chart, in the book's order. Each cell is
  exactly one of:
  - `1`: has the property; `0`: does not;
  - `-` (ASCII hyphen): the book prints a dash, property inapplicable;
  - empty: blank in the book (not discussed/determined);
  - `?`: printed in the book but unreadable/absent in our scan.

  `Chart.long_form()` yields `ChartCell(space, property, mark, status)` with
  `status` a `CellStatus` (has/lacks/inapplicable/blank/unreadable) and
  `.value` True/False for 1/0, None otherwise.

### Validation rules

`topology_by_example.validate.validate` checks: the source has a bibliography
entry; slugs and uniqueness of property/space/chart ids; unique space numbers;
chart columns are known property ids, not repeated, with non-empty labels, and
match the CSV header exactly and in order; chart rows reference known spaces,
no duplicate rows, correct cell count, cells in {`1`,`0`,`-`,empty,`?`};
`complete` charts have a row for every space; `page_layout` references are
valid; chart files exist; chart rows are in ascending space-number order; no
unknown fields in properties/spaces/charts entries (including nested
`defined`, `columns` and `page_layout` mappings).

Separately, `cross_chart_report` compares (space, property) pairs across
charts. Where two or more charts give a definite mark (`1`, `0`, `-`), any
difference is a **disagreement**. A blank or `?` is never compared. Pairs that
are definite in one chart and blank/`?` in another are listed as **fill-in
candidates** (informational; `--fill-in` prints the list).

Genuine disagreements in the print are pinned in the source's
`known_inconsistencies.yaml`: a list of `{space, property, marks: {<chart>:
<mark>, ...}, note}`, validated like the other files. The check CLI reports
disagreements as known (as printed) or unexpected. `--strict` and the
data-integrity tests fail on any unexpected disagreement, and on any listed
one that no longer occurs exactly as listed.

### Merged view and export

`topology_by_example.merged.merged_view(source)` gives one `MergedClaim` per
(space, property) pair in any chart: the raw mark from each chart, and a
merged `status`. The status is `has`, `lacks` or `inapplicable` when all
definite marks agree, `conflict` when they differ, and `unknown` when no chart
has a definite mark. For `unknown`, `unknown_reason` is `blank` (blank
everywhere) or `unreadable` (`?` somewhere). The export CLI writes this in
long form to stdout or `-o FILE`, with status counts on stderr. It is derived
data: never write it into `data/`.

### Compare

`compare <a> <b>` (a generic tool for any two chart layers, e.g. a future layer of another
book; tested on synthetic fixtures) compares chart cells where chart id, space number and
property id coincide. It counts each kind per chart (same, blank→mark,
mark→blank, 1↔0 flip, changes involving `-`, and `?` on either side, also
counted per side), and lists every changed cell. It also reports spaces-index
differences (id/name/page per number) and properties-index differences (ids in
only one source; `defined` page changes).

## The canonical layer (`content/`)

Our own body of knowledge, citing the sources as evidence. Schema, statuses and rules:
`content/README.md` (read it before editing content). In short:

- **New spaces are prepared outside `content/`**, in `staging/spaces/<id>/` (tracked; never read by the loader,
  the check or the site), starting from `python -m topology_by_example.remaining` and `tools/new_space.py`, and
  promoted with `git mv` when complete (`content/README.md`, "Adding a space"); so are new families
  (`staging/families/<id>/`) and members of families. `property-groups.yaml` groups the
  main properties that no study lists, for the grid and the properties index. `space-groups.yaml` names
  groups of spaces (`{id, name, spaces}`, in reading order, basics first; an entry is a space or a family, which
  stands for its members in `order`; a member is never listed alone, an entry at most once): they order and head the
  grid's rows and the spaces index, and spaces in no group follow under "Other spaces". Twenty-two groups at present.

- `properties/`, `spaces/<id>/index.md` + `spaces/<id>/<property>.md` (values we assert
  directly) + `spaces/<id>/results/<id>.md` (results about that one space, its own theory, whether or
  not any proof cites them: semantics as for a general theorem, shown in a Results section of the
  space's page with an anchor and no page of their own, cited by link from any proof, never used by
  the derivation), `families/<id>/` (parameterised families: `index.md` with the parameters, named
  conditions on them with Lean-checked implications, and the Lean `binders` and `space`;
  `values/<slug>.md`, a value for every parameter satisfying its `when` conditions; `results/`, as for a
  space). A **member** is a space with `family`, `hypothesis` (conditions under which its whole row
  holds), `witness` (Lean terms for the parameters; its Lean type is the family's space there) and `example`
  (the witness in words, for the reader), optionally `hypothesis_phrase` (the hypothesis in words, "$X$ is
  countably infinite", linted, shown wherever its condition is), `example_name` (the example space's name
with its article, "the two-point discrete space", linted; the site names the member by it wherever it is an
argument of a construction, and it heads the member's column on the family page) and `order` (its position among the family's
  members wherever they are listed, the grid included; smaller parameters first); it
  inherits as asserted values every family value its hypothesis implies (`content.inherited_values`),
  its own value files hold for the witness only (`content.witness_only`, `Cell.witness_only`), and the
  generated check proves each inherited value for every parameter of the hypothesis and that the witness
  satisfies it. Members are used wherever space ids are (slices, links, cross-ids). A space's `cross_ids.pi-base`
  is one id or a list: a member lists every π-Base space its row covers (each compared with the row; add one only
  once the comparison agrees), and a π-Base id is on one space only; book example numbers may be on several. `operators/`, `theorems/` (`implication`, `transfer`, or `general`: a result stated in
  prose with the Lean declaration that proves it, cited by proofs but never used by the
  derivation; the generated check confirms the declaration and its standard axioms, the content
  checker that the prose says exactly what it says; or `characterisation`: every space satisfying its
  `hypotheses` is homeomorphic to one of its listed `spaces`; for each property with a homeomorphism-
  invariance lemma (`lean_invariant` on the property record, lemmas in
  `lean/TopologyByExample/Theorems/HomeomorphInvariance.lean`) on which the listed spaces agree, derived
  without characterisations, it induces the clause "hypotheses ⇒ that value", which the derivation, the
  slice theory guard and `frontier` use; an induced clause gives a shown derivation only where the content's own theorems give none at the same status; the
  validator checks the list is sharp (each listed space satisfies the hypotheses) and the generated check
  proves each induced clause from the characterisation, the invariance lemma and the listed spaces'
  derivations; content/README.md, "Characterisations"), `axioms/` (beyond ZFC), `slices/`,
  `problems/` (open problems: from the literature, or questions of our own, `origin: here`, with an honest
  `literature_search` sentence that never claims novelty), `conditions.yaml` (side conditions such as "$X$ is nonempty":
  a theorem with conditions applies to a space only where the space records them as established or
  its construction gives them, `nonempty` passing through products (every factor) and sums (some
  summand), and is never in a slice's basis; a transfer theorem with `rule: iff-all` and side conditions
  may name in `forward_lean` the declaration, or `instance`, proving its forward direction ("if every argument
  has P, so does the result") with no condition: that clause is then applied to every space, the generated
  check proves it without the conditions, and the site's statement and reasons name the conditions only with
  the converse. The 26 binary-product iff-all transfers carry `forward_lean: instance`, and
  `open-extension-second-category` names `OpenExtension.not_isMeagre_univ`) and `consistency.yaml` (jointly consistent sets of axiom literals). Markdown with YAML front matter; prose in our own words, never copied from the books
  (pi-Base text only with attribution; prefer writing fresh).
- **Prose** follows `content/STYLE.md`: mathematical exposition for a mathematician, with no
  project-internal framing (slices, base spaces, rows, "asserted"/"derived"), no inline citations
  and no talk of Lean or Mathlib; the prose lint (`content_lint.py`, run by `content check` and the
  data tests) enforces it, with rare exemptions in `content/lint-exemptions.yaml`. Citations go in
  each record's `references` (`{source, locator, note?}`, shown at the bottom of the page together
  with those implied by its cross-ids; `content_references.record_references`). *Counterexamples
  in Topology* is cited as `steen-seebach-2e`; the `steen-seebach` cross-id key names the book and
  holds second-edition ids.
- Every theorem and asserted value has `status` `claimed` (from sources, cited), `proved` (full
  prose proof in the body) or `lean` (Lean-verified; `lean` names the declaration or `instance`).
  Be honest: never mark `proved` without a complete proof.
- **Derived values are never stored.** Rows are derived from asserted values, constructions
  (transfer theorems) and implications, with derivations; a derived value's status is the weakest
  status it depends on. Assert the minimal set; prefer the strongest natural negative fact.
- **Factoring:** a space's proof is a specific fact about the space plus general theorems; general
  arguments are theorems, never inlined in a value proof. **Secondary properties**
  (`role: secondary`: e.g. R₀, hereditarily Lindelöf, countable chain condition, being the order topology
  of a complete linear order) carry these intermediate facts: they are not columns of the grid or
  of any slice, the grid rule does not apply to them, theorems may mention them anywhere, and a
  space's values of them are its *facts* (`content.facts`). A secondary property that a later
  slice needs is promoted to main. The slice check fails if the content's theorems, projected onto
  a slice's properties, imply anything the slice's implications do not.
- **Grid rule:** adding a space means settling it on every main property in `content/`; adding a
  main property means settling it on every space. A cell that cannot be settled yet is an explicit
  `value: unknown` file saying what is known and what would settle it. `content check` (and the
  data-integrity tests) enforce it. An unknown cell contributes nothing to derivations. It becomes a
  **recorded open question** when its file names the open problem that asks it (`problem: <id>`, and the
  problem lists the cell under `cells: [{space, property}]`; both sides are checked): such an *explained*
  cell is published (its space is listed, the cell shown as open and linked to the problem) and accepted by
  `--strict`; an unknown cell with no problem keeps its space out of a publishing build. The grid and status
  roll-ups count explained and unexplained open cells separately. **Open-cell rule:** every grid cell is
  filled where we can (Lean-verified, or independent with every case Lean-verified); every other cell, and
  every open combination of a study, is asked by an open problem on the list. Nothing is `unknown` without a
  problem, nothing is settled only by unformalised material, and no space is left out of a publishing build.
- **Derivation preference:** where several derivations give a value, the one shown (and its short reason
  on the site) is chosen by status (a Lean-verified derivation if any), then one using no clause a characterisation
  induces wherever there is one, then depth (fewest steps back to
  directly proved values), then fewest premises about secondary properties in the last step, then fewest
  premises, then premises earliest in `content/property-order.yaml` (every main property, most basic
  first; a new main property must be added there), then theorem id (`content/README.md`, "Reasons"). Side conditions that another premise implies
  (`conditions.yaml` `implied_by`, Lean-checked) are left out of the short reason, and a side condition is
  named only when the clause applied needs it (none for a forward clause with `forward_lean`).
- Source values (pi-Base via cross-ids, the book via its example numbers and property ids) are shown per cell
  by `content grid`, derived from `data/` at check time and never copied into `content/`, one per source space the
  row covers (`pi-base#S…`, `steen-seebach-2e#N`; a flag names the one that disagrees). Comparison rules: a
  property's `pi-base: "~P…"` cross-id negates π-Base's value; `book_bundles: [t2]` makes the book's mark compare
  with our value *and* the bundled properties' (the crosswalks then record the conjunction); a book dash reads as
  false (a property of a subclass of spaces is false outside it), flagged only where we say true. The book layer
  itself is never changed. Every
  cell where a source disagrees, and every slice difference from pi-Base's projected theory, is
  pinned with a note in `data/crosswalks/content--sources/differences.yaml`; the check fails on
  any unpinned or stale entry.
- Slices: a slice's basis is its *clauses* (`slices.study_clauses`): the implications over its
  properties plus the **chains** its record lists (`chains:`, theorem ids in reading order, e.g.
  first countable ⇒ Fréchet–Urysohn ⇒ sequential, then sequential ∧ countably compact ⇒ sequentially
  compact; the resolvent is computed and validated by `content.chain_resolvent`; key = ids joined by
  `--`). `decide` returns the smallest violated clause or the combination of the base spaces above the
  row (by the slice's `combine`: `sum`, the default, or `product` for properties that no disjoint sum of
  nonempty spaces has but a product of nonempty spaces has exactly when both factors do, such as
  connectedness; every base space of a product study must be established nonempty, and a product study
  may not have open rows), or the independence pair, or `open` when an open problem listing the slice in `studies` asks about a combination the
  row contains; the slice check verifies all 2^n rows, the evaluation of every witness, that the
  rows other than the open ones are AND-closed with base rows exactly their meet-irreducibles, and
  that no open problem is in fact settled. Optional `conditional_spaces` are searched for examples
  of open rows under the problem's `axioms` (`slices.conditional_results`). A slice's optional `lean` field names the
  Lean module and its correctness, completeness and (optional) `count` theorems (shape and axioms checked by
  the generated `SliceCheck.lean`); its optional `conditional` list (`{axioms, completeness, count?, except?}`) names
  results under axioms beyond ZFC (checked with the axiom statements as hypotheses; the slice check requires
  every open row to occur under them, except those an `except: {combinations, lean}` leaves out: exactly the
  open rows with no witness under the axioms, the Lean list checked to be them, the completeness theorem
  stated outside it and the count as a range) and the site states them on the study page. An open problem's optional
  `lean` list (`{declaration, statement}`) names the Lean results its page relies on, each with a
  one-sentence statement (prose, linted), shown with "See it in Lean"; an axiom's optional `negation` is how
  its negation is written (`𝔱 > ℵ₁`). `status` emits the JSON roll-up for the site's front page,
  including that field under `algorithm`. A slice may be `in_progress` (checked like any other, left
  out of publishing builds; no current study sets it), may give its Lean module name (`lean_name`, e.g. `S2`) and its position
  on the front page (`order`). A space's results may carry an `order` (their position on its page).
- `uv run tools/gen_content_check.py` generates `lean/TopologyByExample/Generated/ContentCheck.lean`,
  which states every `lean`-status theorem and value from the content and proves it (general theorems and
  results about spaces: the declaration exists and uses only the standard axioms); `lake build`
  checks it. Never edit the generated file. Hand-written Lean the content names goes under
  `lean/TopologyByExample/{Axioms,Operators,Spaces,Theorems}/` (imported by the generated file).

## The published site (`topology_by_example.site`)

**The site lists only what has been proved in Lean; unformalised content never appears in a publishing
build.** A slice marked `in_progress` is left out of publishing builds entirely (its properties that no
published slice lists are demoted to secondary there, so they are not grid columns), and `--strict` means
"every *published* slice, with its spaces, is fully verified" (open rows that a recorded open problem
explains are allowed and shown as open). Open problems (`problems/`) are not Lean
results and appear in every build, on an "Open problems" list (grouped: from the literature, then questions of
our own) and a page each, which lists the grid cells it asks; axioms have their own list and
pages (statement, "See it in Lean", consistency references, what uses them). `uv run python -m topology_by_example.site build [--out DIR] [--source-base-url URL] [--slice ID]
[--strict] [--drafts]` generates a static site (default `_site/`, gitignored) from `content/` and prints
what it excluded and why (`site/publish.py`): theorems and directly proved values not `lean`; spaces whose
whole row is not determined by Lean-verified material, apart from explained open cells (left out entirely); body links to excluded items
(shown as plain text). A study is never shown as a table of all 2^n rows: its page (under `studies/`) lists its **minimal impossible combinations** (one per basis clause, as
the partial combination it forbids, with its theorem or, for a chain, its theorems in order; `slices.ImpossibleCombination`,
supplied through the hook `Site.impossible_entries`), the **combinations that occur** (basic examples
first, then their disjoint sums, or their products in a study whose `combine` is `product`; filterable), and, in sections of their own, combinations that are *open* (linked to an
open problem whose `combinations` contain them, with what is known under extra axioms) or independent. The "decide a
combination" control embeds the package's answer for every combination up to `DECIDE_LOOKUP_MAX` (8) properties and
otherwise computes it in the browser (`site.js` `decideCombination`, tested with Node against `decide` on every
combination of every real study; `build --decide-lookup-max -1` forces that mode). A combination counts as occurring or
impossible only if its example/theorems are Lean-verified; otherwise it is *expected* (the content records an answer
not yet in Lean; nothing unformalised is linked) or *open* (no answer). `--strict` (for publishing a finished slice) fails if any row
or cell is expected or open, except a row that is open because a recorded open problem asks about it. `--drafts` (local review only, never published) includes unformalised material,
labelled "not yet formalised", with a banner on every page. `... serve [--build] [--port N]` previews on
127.0.0.1 (serving the checkout). **Families** have one page each (`families/<id>.html`: definition and
description, the family's results `r-<id>`, the members' rows side by side with the differing properties marked,
the family's values `v-<id>` with proofs, under two subheadings ("For every space of the family", "Under
conditions"), each headed by what it states (a value that restates its only condition,
whose family condition names that `property`, is headed by the property alone and introduced as the condition;
legends say values are proved once for the family), then a section per member `m-<member>`
leading with its condition, its `example` and how it differs from the other members, then everything a space page
has, every id prefixed `m-<member>-`), with an "On this page" list of these sections and the members. A family with one member says so and shows
its one row, with no comparison between members. A member is named by what its row covers ("Indiscrete space with at least
two points"), its familiar example's name an alias; members have no page, and every link to a member (or its values and results) goes to its section
(`Site.href`, `Site.anchor`). The grid's rows and the spaces index are in the groups of `space-groups.yaml` (a heading row per group that
folds it, a section per group), the grid has a heading row per family above its members (a rule beneath the last member, `tr.family-end`,
closes the block), the spaces list gives the family once with its members beneath (in a ruled block), and
search finds both. A **construction's page** lists its transfer theorems grouped as the properties index
groups the properties, each under the property it says of the constructed space
(`Site.theorems_by_property_group`; secondary properties under "Properties used in proofs"). Pages list a space's main values and, in a **Facts** section, its positive facts
and its directly proved negative ones (negative facts that merely follow from theorems are shown only where a derivation
cites them), then, in a **Results** section, its results (each with an anchor `r-<id>`, statement, proof and "See it
in Lean"; only `lean` ones in a publishing build), before the table of properties and the proofs. **Backlinks**
(`Site.citations`, computed from the body links of the prose a build shows, so never from excluded material): a theorem's
"Where it is used" section lists the places whose prose cites it (space pages, at the cited proof's or result's anchor;
other theorems; anything else), after the uses its derivations make of it and without repeating them, and is omitted
for a general theorem nothing cites; a result cited elsewhere gets a "Used in" line; constructions and axioms list
their citations too. A **References** section at the bottom of each page is exactly `record_references` (a value's own
references sit with its proof). The Lean library `lean/TopologyByExample/**` (except the holding directory `Wip/`) is presented as reading pages under
`lean/` (one per module: docstrings as prose, each declaration with an anchor, its statement highlighted at build time
with Pygments and its proof collapsed); every space, theorem, proof, property, construction and slice has a **"See it
in Lean"** link to its declaration, or, for `instance` or Mathlib-proved results, to its statement in the rendered
`Generated/ContentCheck.lean`. A built space's construction line, the spaces list and a study's sums and products
say the construction in words: the operator's `phrase` (`"the product of {arg1} and {arg2}"`; default "the <name> of
..."; a product of a space with itself is "the square of X", `build.SQUARE_OPERATORS`), the words before "of" linking to the operator, each argument by its subject form, or, for a member, by its
`example_name` linked to the member's section (in a formula, without its article: "Discrete space $\mathbb{N}$ ×
..."). The build fails if a declaration the content names is missing. Reader-facing pages
other than About, Errata and the Lean pages carry no Lean identifiers, source ids or internal vocabulary (tested), and
the real-content build runs the prose lint (`SiteConfig.lint`).

**Navigation.** Every page has a slim header (the site's name; on narrow screens a Menu button) and a **sidebar**,
`<nav id="site-nav" aria-label="Site">`, in groups (`build.NAV_GROUPS`): a "find a page" box (searches names and
aliases in `static/search-index.js`, written at build time and loaded on first use, as a script so that it works from
`file://`), Home, *Explore* (Spaces, Properties, the grid, Constructions), *Results* (Theorems, Studies with each study
beneath), *Frontier* (Open problems, Axioms beyond ZFC), *About* (About, Errata, the Lean library); the current
section and page carry `aria-current`. It is sticky on wide screens and folds behind the Menu button below 56rem.
**It works without JavaScript**: an inline script in each page's head adds the class `js` to `<html>` before the page
is drawn, so script-only controls (`.js-only`: the Menu button, filter boxes, the decide control and the combination
filters) are laid out from the start and hidden without a script, while the no-script fallbacks (`.no-js-only`: a
Menu link to `#site-nav`, which shows itself as the link's `:target`) are hidden with one; nothing shifts on load.
`check.check_site` requires on every page a skip link to `#main` first, the site menu and exactly one
`<main id="main">`. Output directories are named as the reader meets them (`build.OUT_DIRS`: slices under `studies/`,
operators under `constructions/`; content directories keep their names). **The front page** introduces the site from
`content/home.md` (its body; see `content/README.md`), then states what is different (computed/generic copy), counts
(from the content: the grid's rows, the pages they are on (one per space that is not a member, one per family),
the main properties and the supporting (secondary) ones, theorems, studies, open problems), "ways in", the **featured items** of `home.md` (a publishing build drops one whose page it does not
show, listed under exclusions), and one line per study (`study_order`) linking its page; each study's lists and decide
control are on its own page, and the studies list gives each one's summary and links into its sections. **Leading on:**
a breadcrumb above each record's title; on a space page, "Spaces most like this one" (`Site.similar_spaces`: at most
`SIMILAR_MAX`, differing in at most `SIMILAR_MAX_DIFF` main properties, with the differences in words); on a property
page, examples of spaces with and without it (`property_examples`, those proved directly first) before the full
table, and its theorems grouped by kind; previous/next between studies. **Listings** (spaces: by the groups of `space-groups.yaml`, else
defined directly, then built; properties: by study, then those used in proofs; theorems: implications, per construction, general) have a
filter box (`.list-filter`, items `data-filter`, groups `data-filter-group`) that shows everything without a script.
A group longer than `LIST_SECTIONS_MIN` (40) falls into sections: the spaces alphabetically by plain name (with a line
of letters to jump to; a family is one entry, under its own name, with its members beneath:
`Site.space_list_entries`, `Site.alpha_sections_entries`), the implications by the property their conclusion is
about (`Site.alpha_sections`, `Site.implications_by_conclusion`).

**The grid page** (`templates/grid.html`, rows written by `Site.grid_body` rather than the template engine) is built
for ~230 rows × 44 columns: the header row and the space column are sticky inside the table's own scroll box; each
column group has a button folding it to a narrow stub; script-only controls (`.grid-tools`) filter the rows by name
and aliases (`<tr data-filter>`) and by up to three properties a space must have or lack (true or false cells only),
all from the table itself (`site.js` `gridRowMatches`, tested with Node); without a script the whole table shows. A
cell is `<td class="t|f|i|u"><a href="spaces/<id>.html#p-<property>"><i>true</i></a></td>` (for a member of a
family, a link to its section of the family's page, `#m-<id>-p-<property>`). A family has a heading row
(`tr.family-row`) above its members (`tr.member-row`); the filters show it when one of its members is shown, and
folding a column group narrows it with the rest. The value in words is
visually hidden (screen readers read it with the row and column headers, real `<th scope>`), the mark (✓ ✗ ⊥ ?) is
drawn by the stylesheet with an empty text alternative, and hover text is added by the script. Measured on the
synthetic 230 × 44 tree (`tests/big_fixture.py`): about 780 KB (41 KB gzipped); the previous markup (a title and
two spans per cell, about 290 bytes) would have been about 2.9 MB.

**The properties by strength.** A study's minimal impossible combinations of the form "A but not B" are the
implications between single properties: the study page draws them, right after the introduction, as a diagram
(`site/hierarchy.py` picks them; `site/dag.py` lays them out at build time, Sugiyama-style, and emits inline SVG: no
script, no external library, colours from the CSS variables). It draws the transitive reduction (an implication that
follows from others is named beneath as "also proved directly"); a chain of theorems is a dashed arrow; boxes link to
property pages, arrows to theorem pages (a chain to its list entry); labels are plain text (`Site.plain`), since
MathJax cannot typeset SVG text. Rows or columns are chosen per diagram (`direction="auto"`); a diagram keeps at least
three quarters of its size and scrolls sideways in its own box on a phone. A collapsed `<details>` beneath lists the same
implications with their "See it in Lean" links and carries their `#x-<study>-<key>` anchors (`site.js` opens it when a
link lands inside). The other minimal impossible combinations (several hypotheses) are listed as results right after it, each
stated as its theorem (or chain) with the combination it rules out as the consequence; then come the decide
control, the combinations that occur, the open and independent ones and the results beyond ZFC. Copy that
names how examples are combined (the summary, the occurring lists' headings, the About page) is computed from
each study's `combine` and the operator's record (`Site.combine_words`, `Site.combine_groups`). The grid
groups its columns by study (`Site.property_groups`, a list of (`ColumnGroup`, properties)): a study whose properties all belong to another study
has no group, and each property joins the first remaining study (in `study_order`) that lists it; the main
properties no study lists follow in the named groups of `content/property-groups.yaml` ("Further compactness
properties"), then under "Other properties". The properties index uses the same groups. It draws the same
kind of diagram for the Lean-verified implications between single main properties, one diagram per study's
group of columns (a named group joins the diagram its `diagram` field names: the five groups of the property
phase join the separation, countability-and-compactness and connectedness diagrams), and lists the
implications between properties of different diagrams after them (`hierarchy.property_overview`).

Generator: `src/topology_by_example/site/` (`build.py` views and pages, `publish.py` the Lean-only rule,
`render.py` Markdown with TeX emitted as `\(...\)`/`\[...\]` in `.math` elements for MathJax, linted at build
time, `lean_pages.py` the textual Lean parser and highlighter, `check.py` HTML/link/anchor checker); Jinja2 templates in
`site/templates/`, hand-written CSS/JS in `site/static/`. MathJax 4.1.3 and its font are vendored in
`site/static/vendor/` (see LICENSING.md; never edit them) and loaded, on pages with mathematics, from the
site itself: **a page loads nothing from another host** (`check.external_resources`, tested) and works
offline and from `file://`. `SiteConfig.mathjax` (`MATHJAX_VENDORED` by default; `MATHJAX_CDN`, pinned with
SRI, via `build --mathjax-cdn`) chooses where it comes from. **Pages are generated only from `content/` and the package's computed views** (rows and
derivations, `grid`, `decide`/`check_slice`, source comparisons and pinned notes, which appear only on the
errata page): never write a fact about a space, property or theorem into a template. The build fails on
invalid content, a body link that does not resolve, broken math, an undefined template variable, malformed
HTML or a broken internal link/anchor. Tests: `tests/test_site.py` (fixture), `tests/test_site_data.py`
(real site).

## Enumeration and frontier tooling (exploratory)

`python -m topology_by_example.enumerate` projects pi-Base's theory onto a property set with a
SAT solver (dependency `python-sat`): which of the 2^n rows are consistent, a minimal clause set
with pi-Base citations, witnesses from pi-Base, open rows, and a sum/Horn analysis (AND-closure,
base rows). `--preset S1|A|A+|B|B+|C|C+|D|D-|E-<chart>` or `--properties P28,P27,...`;
`--summary` (table over presets), `--lattice` (sum structure only), `--count` (exact model
counts, via `topology_by_example.modelcount`, a small #SAT counter), `--format json`, `-o FILE`.
Outputs go under `work/enumerate/` (gitignored). Its sum/product preservation rules and its
Mathlib-space tiers are **unverified heuristics**; only `content/` is canonical (the slice check
cross-checks against the projection).

`python -m topology_by_example.frontier` maps what `content/` leaves unsettled, to choose what to import or
prove next. It enumerates, exactly up to `--max-size` literals (default 5), every **minimal unresolved
combination** of property values: consistent with the content's implication theorems (a SAT check over all
properties, main and secondary, side conditions as variables; status at least `--status`, default `lean`;
axioms only those `--assume`d, so ZFC by default) but realised by no known space, while every smaller
sub-combination is. Known spaces are the content's spaces and their closure under the recorded operators,
evaluated by the content's own derivation and kept only when not dominated (`--max-depth`, default to the
fixpoint; `--jobs N` worker processes). Each combination is annotated with the open problem or open cell that
asks it, whether π-Base's theorems refute it, which π-Base spaces and book examples have it (marking ours),
and whether it is witnessed under one more axiom through an independent value. The text report gives counts
by size and category (problem, pibase-theorem, source-space, under-axiom, residue), the spaces and π-Base
theorems to import ranked by how many combinations they settle (with a greedy cover), the residue (settled by
no source and asked by no problem: candidates for new open problems) and every combination; `--format json|csv`
gives the full lists. Options: `--study ID` or `--properties p,q,...` (default: the main properties), `--also`,
`--no-sources`, `--top N`, `-o FILE`. Outputs go under `work/frontier/` (gitignored). Tests:
`tests/test_frontier.py` (synthetic content, plus a small run on the real data). It does not scale to 44
properties by brute force (its enumeration over 88 literals to size 6 grows about 60-fold, its construction
closure quadratically in spaces): run it per study or property group (`--study`, `--properties`).

`python -m topology_by_example.remaining` is the worklist for adding a space and the grid phase's progress
report. For a space of `content/`, a staged one (`staging/spaces/<id>/`, loaded on top by
`content.load_staged_spaces`), or one not yet anywhere (`--pibase S…`, `--book N`, `--construction "op(a, b)"`;
`--assume p,~q` adds proposed values): the derived row with status; per main property the sources' values
(π-Base asserted or deduced, with the last theorem, its premises and the whole chain; the book's merged mark, through
the properties' cross-ids; "no π-Base property"/"no book column" where there is none), disagreements, and the
*prediction* where they agree; predicted values our theorems refute; a **greedy** suggested set of values (main or
secondary) from which our theorems (status at least `--status`, default `lean`) derive every predicted value; the
**necessarily direct** cells (no other predicted value gives them) and, among them, the theory gaps (π-Base deduces
them; the π-Base theorems none of ours cites, and the π-Base properties outside our vocabulary it starts from); what
a construction's transfer theorems give. New spaces are assumed `nonempty` (`--conditions`). `--all` reports every
content and staged space and every source space not yet ours (π-Base spaces, and book examples with no π-Base
counterpart); `--gaps [--properties p,P000022]` ranks the π-Base theorems inside our vocabulary (plus named π-Base
properties) by how many necessarily direct cells each alone would make derivable, lists those outside it that
π-Base's deductions use, and the single-property implications π-Base gives and our theorems do not refute
the negation of (printed with a caution: π-Base may bundle differently). For a member of a family it states the
hypothesis its row holds under and marks the values inherited from the family (`family value <family>/<id>`); staged
members and staged families (`staging/families/`) are loaded too. A source space not yet ours that the crosswalk
lists among the instances of a book example one of our members carries (`remaining.family_instance`) is flagged as
an instance of that family, with the members' hypotheses: if it satisfies one, that member's row covers it (once
the comparison agrees, add its id to the member's `cross_ids.pi-base` list; it then counts as imported and is no
longer listed), otherwise it needs a new member. Source values are predictions to verify;
the tool never writes `content/`. Tests: `tests/test_remaining.py`.

## Design direction (decided by the project owner)

- **The product:** two bodies of knowledge.
  - Studies of each space: which properties hold, with justification, and for
    an independent property exactly which set-theoretic conditions decide it.
  - Theorems relating properties, each with the set-theoretic axioms it needs.

  The space × property table is an index derived from these, not the end
  product.
- **Table values** are true / false / independent of ZFC, a bare third value
  whose details live in the space study. Properties are binary within a given
  model of set theory.
- **Subclass properties:** a property that only makes sense for a subclass of
  spaces is false outside that class.
- **Parameter-dependent families** are families (`content/families/<id>/`): one page per family,
  one grid row per *member* (a space with `family`, a `hypothesis` on the parameters under which its
  whole row holds, and a Lean `witness`). Members are chosen to give each distinct row; nothing is
  claimed about parameters no member covers, and the full range of parameters giving a row need
  not be established. Values proved for the whole family (under conditions) are inherited by every
  member whose hypothesis implies the conditions; a member's own values hold for its witness only,
  and are marked so.
- **Definitions** will be modernised, and new spaces may be needed as a result.
  - For now, and in formalisation work, use the source's definitions but
    explicitly call out every place they differ from modern usage.
  - Prefer unbundled definitions, with no separation axioms built into
    compactness, paracompactness, etc.
  - The owner decides contested definitions.
- **Ambiguity:** where a source's definition is ambiguous or incomplete and an
  obviously intended reading exists, adopt it and say so. Formalisation is the
  check.
- **Source layers** under `data/sources/` are evidence to be cited by the
  canonical layer. They stay faithful to the print, including its dashes,
  blanks and inconsistencies.
- **Sources are claims with provenance, not facts.** Many errors are expected in
  the book and in pi-Base. Who asserts a value is recorded separately from its
  verification status, and Lean verification is the arbiter.
- **Source disagreements are tracked, not led with.** Work is driven by the studies; where a
  source disagrees with our content the difference is pinned with a note
  (`data/crosswalks/content--sources/differences.yaml`, shown on the site's errata page), and
  book–π-Base disagreements are pinned in `data/crosswalks/steen-seebach--pi-base/disagreements.yaml`.
- **Formalisation target: Lean.** Mathlib's definition is canonical wherever one
  exists; new definitions should be in Mathlib's spirit. Our Lean code aims at
  Mathlib-inclusion standard.
- **Reader-facing prose:** mathematical exposition only (`content/STYLE.md`); references at the
  bottom of every page; Lean is presented by the site (a "see it
  in Lean" link on each space, theorem and proof), never described in the prose. The prose is
  written by a Sonnet pass and checked for mathematical content by Opus; a prose rewrite never
  touches front matter.
- **Results are proved in Lean before they are listed:** the published site shows only Lean-verified
  results; anything not yet formalised is left out (or, for a slice row, marked expected/open).
- **Proofs are factored:** a space's proof is a specific fact about the space plus general
  theorems; general arguments are theorems, not inlined. Secondary properties carry the
  intermediate facts (a property useful only for intermediate proofs, or one a later slice will
  make main); each space lists its facts.
- **Definitions state what a property is and stop:** no disclaimers about what is not assumed;
  another author's extra assumption is a positive terminology note (`content/STYLE.md`).
- **Goal for a slice:** an *algorithm* that takes a row (a true/false assignment to the slice's
  properties) and returns either a minimal theorem refuting it or an example built from a base
  library of spaces and operators, and ultimately a Lean proof that the algorithm is correct.
- **Horn structure:** for the S1 properties a disjoint sum has a property iff both summands do,
  so realisable rows are closed under AND, the theory is Horn, and every realisable row is the
  AND of the meet-irreducible ("base") rows above it; witnesses are sums of base spaces. For
  properties that hold of a product of nonempty spaces iff they hold of both factors (connectedness),
  the same holds with products of nonempty base spaces as the witnesses.
- **Axioms beyond ZFC are tracked as their own concept**, to keep independence results under control
  (we do no forcing of our own). Add one only when a specific result needs it, and only if its statement
  can be formalised in Lean (the consistency proof is not) and the literature proves its consistency
  relative to ZFC (cited; also for its negation if the negation is used). Results that use an axiom take its
  statement as a Lean hypothesis. Joint consistency of several axiom literals is recorded (cited, or
  inferred from one cited axiom through Lean-verified implications) only when a result assumes them
  together. **No completeness is aimed at** for axioms, their implications or their joint consistency,
  unlike the properties.
- **Open problems** met on the way (from the literature or our own) are recorded in `content/problems/`
  and shown on the site, solved or not; they are tackled where encountered, but solving them is not the
  point, and some unknowns are fine.
- **Independence:** a row whose realisability is independent of ZFC gets a pair: an extension of
  ZFC with a witness constructed under it, and an extension under which non-existence is a
  theorem (not claimed exhaustive). Consistency of the extensions is cited, not formalised, so
  spaces (`requires`) and theorems (`axioms`) can carry required axioms.
- **Studies.** Start small and do the full theory of a few properties; studies are combined by
  split and merge. Six are published (all in `content/slices/`); the grid is 183 rows × 44 main
  properties (8052 cells: six independent of ZFC, each with its two cases in Lean, five open, each asked by
  an open problem, every other one Lean-verified; the empty space is among the spaces: it is not nonempty,
  so nothing may assume spaces are). The rows are on 168 pages: 156 spaces with a page each and 12 families
  whose 27 member rows share their family's page; in 22 groups (`space-groups.yaml`). Besides the 44 main
  properties there are 22 secondary ones. 629 theorems, all Lean-verified: 209 implications, 274 transfers
  (product 79, open extension 51, sum 47, countable power 40, one-point compactification 31, closed extension
  26), 145 general, one characterisation. Six operators. 26 differences from the sources (21 grid cells and
  five slice differences from π-Base) are pinned in `data/crosswalks/content--sources/differences.yaml`.
- **First study (S1, published):** first countable, second countable, separable, Lindelöf, metrizable,
  Hausdorff (Mathlib: `FirstCountableTopology`, `SecondCountableTopology`,
  `TopologicalSpace.SeparableSpace`, `LindelofSpace`, `TopologicalSpace.MetrizableSpace`,
  `T2Space`). 20 of 64 combinations, eight basic examples (`content/slices/s1.md`).
- **Second study (compactness, published):** compact, σ-compact, Lindelöf, countably compact,
  sequentially compact, weakly locally compact, Hausdorff (Mathlib: `CompactSpace`, `SigmaCompactSpace`,
  `LindelofSpace`, `CountablyCompactSpace`, `SeqCompactSpace`, `WeaklyLocallyCompactSpace`, `T2Space`).
  Seven implications, 22 of 128 combinations, eight examples (`content/slices/compactness.md`; research in
  `notes/slice-2-compactness-research.md`).
- **Third study (the merger of the first two, published):** the eleven properties of S1 and the
  compactness study together (`content/slices/countability-and-compactness.md`, Lean name `S3`). Seventeen
  implications (two of them chains through secondary properties), 86 of 2048 combinations occur in ZFC from
  eighteen examples, and two are **open**: they are Nyikos's Problem 1 (`content/problems/nyikos-problem-1.md`),
  shown as open on the site. Both occur if 𝔱 = ℵ₁ (in particular under CH), so the study is complete under
  either axiom, with exactly 88 combinations; the study record's `conditional` field names those Lean results
  (plan and hand-off notes in `notes/merged-study/`).
- **Fourth study (separation axioms, published):** T₀, T₁, Hausdorff, Urysohn, regular, completely
  regular, normal, completely normal, perfectly normal (Mathlib: `T0Space`, `T1Space`, `T2Space`,
  `T25Space`, `RegularSpace`, `CompletelyRegularSpace`, `NormalSpace`, `CompletelyNormalSpace`,
  `PerfectlyNormalSpace`; `content/slices/separation.md`, Lean name `S4`). Unbundled definitions: regular,
  completely regular and the normality properties assume no T₁. Ten clauses (seven implications and three
  chains through the secondary property R₀ and Urysohn's lemma), 19 of 512 combinations, ten basic examples
  (among them Mysior's space, the indiscrete space with at least two points, the cofinite naturals and a countable Hausdorff
  non-Urysohn space), all in ZFC. Its eight new properties are main, so the grid settles them on every space;
  the cells it cannot settle are asked by open problems (below). Research and parcels in `notes/separation-study/`.
- **Fifth study (metrizability, normality and compactness, published):** Hausdorff, regular, normal, first
  countable, second countable, separable, Lindelöf, compact, countably compact, metrizable, sequentially
  compact (Mathlib names as above; `content/slices/metrizability-normality-compactness.md`, Lean name `S5`).
  Twenty clauses (four of them chains: through σ-compactness, through perfect and complete normality, through
  Fréchet–Urysohn and sequential, and through T₁, R₀ and complete regularity), 118 of 2048 combinations occur in
  ZFC from nineteen basic examples (among them Vaughan's space, the Franklin–Rajagopalan space with a point at
  infinity, its product with its one-point compactification, and the left ray topology on ω₁), and
  four are **open**: first countable, separable, countably compact and regular but not compact, split by
  normality and Hausdorffness. The two normal ones are asked by Nyikos's Problem 1, the two non-normal ones by
  Vaughan's question (`separable-countably-compact-non-normal`, from the literature: a separable, first
  countable, countably compact, regular non-normal space in ZFC). Under 𝔱 = ℵ₁ (and so under CH) the two
  normal ones occur (the Franklin–Rajagopalan space, and its sum with the two-point indiscrete space), so
  between 120 and 122 combinations occur; the `conditional` entries name those Lean results, with the other
  two as their `except`. Research and parcels in `notes/highlights-study/`.
- **Sixth study (connectedness and disconnectedness, published):** connected, path connected, locally
  connected, locally path connected, totally disconnected, totally separated, zero-dimensional, T₀, T₁,
  Hausdorff (Mathlib: `PreconnectedSpace`, our `PathPreconnectedSpace` (Mathlib's `PathConnectedSpace` demands
  nonemptiness), `LocallyConnectedSpace`, `LocallyPathConnectedSpace`, `TotallyDisconnectedSpace`,
  `TotallySeparatedSpace`, `ZeroDimensionalSpace`, `T0Space`, `T1Space`, `T2Space`;
  `content/slices/connectedness.md`, Lean name `S6`). It **combines examples by products** (`combine:
  product`): no disjoint sum of two nonempty spaces is connected, and each property holds of a product of two
  nonempty spaces exactly when it holds of both factors. Thirteen clauses (three of them chains through the
  secondary properties discrete and indiscrete), 41 of 1024 combinations, thirteen nonempty basic examples
  (among them the comb, the cone over the lexicographic square, the cofinite reals, the convergent sequence
  with two limits and Mysior's space), all in ZFC. Research and parcels in `notes/connectedness-study/`.
- **The property phase (grid completion, integrated):** eighteen main properties that no study lists, in
  the five named groups of `content/property-groups.yaml`: functionally Hausdorff and semiregular; the
  countable chain condition; limit point compact, pseudocompact, locally relatively compact (the book's
  "strongly locally compact"), σ-locally compact, paracompact and countably paracompact; completely
  metrizable and second category; hyperconnected, ultraconnected, strongly connected, totally path
  disconnected, scattered, extremally disconnected and discrete (limit point compactness, the countable chain
  condition and discreteness were secondary before). New secondary properties: Baire, locally compact
  (Mathlib's `LocallyCompactSpace`), has an isolated point, sequentially discrete. They come after the older
  properties in `content/property-order.yaml`, as less basic, so that ties keep the older reasons. No study
  lists them; every study's theory guard still passes. Research, parcels and hand-back notes in
  `notes/grid-completion/properties/`.
- **Batch 1 of grid completion (integrated):** 34 rows on the grid, giving 73. Base rows of Mathlib types:
  the real line, `[0, 1)`, the circle and the sphere. Constructed rows: the plane, the closed half-plane and
  the torus (products), the Cantor set, the Hilbert cube and the countable powers of ℝ, ℚ and the uncountable
  discrete space (countable powers), the double pointed cocountable and odd–even topologies (products with the
  indiscrete pair), the one-point compactifications of ℚ and of ω₁ (`[0, ω₁]`), the Tychonoff plank and
  `ω₁ × [0, ω₁]`. Six new families (`content/families/`): particular point topologies (`ClosedExtension X`, X
  discrete; 3 members), excluded point topologies (`OpenExtension X`; 2), cocountable topologies (1), Fort
  spaces (`OnePoint X`; 1: the countably infinite Fort space is the ordinal space ω + 1 and shares that row),
  countable ordinal spaces (`Set.Iio α`, `α : Ordinal.{0}`; 2) and right order topologies
  (`Topology.WithUpper X`; 6); the discrete family gained a finite member. New secondary properties:
  Alexandrov (Mathlib's `AlexandrovDiscrete`), almost discrete, hereditarily connected and anticompact
  (`Theorems/SmallClasses.lean`), with their implications; new transfer theorems for products with an
  indiscrete factor and for the factors of a product (`Operators/ProductTransfers.lean`). Homeomorphic spaces
  share a row; notable special cases (the one-point space, the empty space, the Sierpiński space, the left
  ray topology on ω₁) keep their own pages, linked from the families. **Naming** follows the book: the
  *closed extension* (Example 12, item 20; `X` is a closed subspace, the new point lies in every nonempty
  open set) is the `closed-extension` operator, Lean `ClosedExtension`; the *open extension* (Example 16,
  item 8; `X` is an open subspace, the new point's only neighbourhood is the whole space) is Lean
  `OpenExtension`. (Until 2026-11-30 the two names were swapped; notes
  written before then use the old names.) Research and parcels in `notes/grid-completion/batch-1/`.
- **Batch 2 of grid completion (integrated):** 53 rows, giving 126. A new operator, the **open extension**
  (`content/operators/open-extension.md`, Lean `OpenExtension`, `Operators/OpenExtension.lean`), with 51
  transfer theorems and a general one (`X` is an open subspace); it is named, after the book, opposite the
  closed extension: the open extension adds a point whose only neighbourhood is the whole space (`X` open in
  it), the closed extension a point lying in every nonempty open set (`X` closed in it); transfers for products with a discrete factor (`product-with-discrete-{first,second}-factor-*`)
  or an indiscrete one, and for one-point compactifications (`Operators/ProductTransfers.lean`,
  `Operators/OnePoint.lean`); seven implications and general results on ordered spaces, lexicographic sums and
  Alexandrov spaces (`Theorems/OrderIntervals.lean`, `LexicographicSum.lean`, `AlexandrovSpaces.lean`). Two new
  families: fortissimo spaces (`Theorems/FortissimoSpaces.lean`; 1 member) and lines with several origins
  (`Theorems/LinesWithOrigins.lean`, a general `WithOrigins X p I`; 3 members). Base rows: plane continua
  (three sine curves, the Warsaw circle, two infinite brooms, the Hawaiian earring), the long ray, open long ray
  and long line, the Niemytzki plane, the Michael line, the deleted Tychonoff plank, the fans (metric,
  sequential, Arens), coarse topologies on ℝ (compact complement, overlapping and interlocking interval),
  topologies on the integers (Khalimsky, divisor, prime ideal, Appert, single and free ultrafilter), the
  modified Fort space, the pseudocircle, a poset with two zeros and the circle with two origins. Constructed rows:
  five sums (among them the either-or topology), eight products (among them the double pointed reals, the nested
  interval topology and the Michael line times the irrationals, which is neither normal nor countably
  paracompact), two closed and two open extensions, and the one-point compactifications of the long ray, the
  sequential fan (the book's maximal compact topology; that of the metric fan is homeomorphic to it) and the
  Arens–Fort space. A constructed row over a family member stands for the construction over every space the
  member stands for (the deleted integer topology is a cross-id of the odd–even row). New Lean files:
  `Spaces/{AppertSpace,ArensSpace,Brooms,CircleTwoOrigins,CompactComplement,DeletedTychonoffPlank,
  DivisorTopology,Earring,EitherOr,FreeUltrafilterTopology,IndiscreteSums,InterlockingInterval,KhalimskyLine,
  LongLine,LongRay,MetricFan,MichaelLine,MichaelLineTimesIrrationals,ModifiedFort,NestedInterval,NiemytzkiPlane,
  OpcArensFort,OpcRationalsSquare,OpcSequentialFan,OverlappingInterval,PosetTwoZeros,PrimeIdealTopology,
  Pseudocircle,SequentialFan,SimpleProducts,SineCurves,SingleUltrafilter}.lean`,
  `Theorems/{AlexandrovSpaces,FortissimoSpaces,LexicographicSum,LinesWithOrigins,OrderIntervals}.lean`; no
  new file under `Operators/` (`OpenExtension.lean`, written for the excluded point family, gained the
  transfers) (`lean/README.md` describes each). Research and parcels in
  `notes/grid-completion/batch-2/`.
- **Batch 3 of grid completion (integrated):** 57 rows, giving 183, on 56 new pages. New secondary
  properties: submetrizable and having a closed discrete subset of cardinality 𝔠, with Jones's lemma in that
  form, Dowker's theorem (perfectly normal ⇒ countably paracompact), metrizable ⇒ submetrizable ⇒ functionally
  Hausdorff, and countably compact linearly orderable ⇒ sequentially compact; product transfers for Lindelöf
  times compact and for the Lindelöf and extremally disconnected factors of a product; the one-point
  compactification of a completely normal, Hausdorff, weakly locally compact space is completely normal; general results on collapsing a
  closed set to a point, twin points, deleted products (the planks) and Baire topologies on the plane. The
  Niemytzki plane, the rational sequence topology and the Sorgenfrey plane now carry the closed discrete
  continuum fact, from which their non-normality and non-countable-paracompactness derive (the Sorgenfrey
  plane keeps its direct proof of non-normality). A new family, the closed-ray topologies
  (`Theorems/ClosedRayTopologies.lean`; 2 members). Rows: planks (Alexandroff, Thomas, Dieudonné, deleted
  Dieudonné), extensions of the real line by the rationals or irrationals and of the plane, the countable
  complement extension, the deleted sequence of intervals, the reals with a cocountable point, plane
  topologies (butterfly, rational tangent disc, deleted diameter and radius, half-disc, radial plane), doubled
  points (telophase, modified telophase, `[0, ω₁]` with its endpoint doubled, the everywhere doubled line,
  the double origin plane), ordered spaces (ω₁ + 1 + ω*, the cofinite left ray on ω₁, the strong parallel
  line), the altered long ray and the long circle, the Arens squares, the irregular lattice, the Golomb and
  Kirch spaces, the irrational slope topology, the strong ultrafilter topology and Katětov's subspace of βℕ,
  the Knaster–Kuratowski fans, nested rectangles and angles, the infinite cage, the wheel with detached
  spokes, the integer broom, the post office and radial metrics, the radial interval, the countable bouquet
  of circles, the real projective plane, concentric circles, the Alexandroff square, and three small
  non-Hausdorff spaces. The book's minimal Hausdorff topology (#100, π-Base S000098) is the existing
  `non-urysohn-space` row. Fifteen cells are pinned as source differences (among them a new book error on the
  countable complement extension and one on the integer broom shared with π-Base). New Lean files:
  `Spaces/{AlexandroffPlank,AlexandroffSquare,AlteredLongRay,ArensPlane,ArensSquare,ArithmeticProgression,
  ButterflySpace,CofiniteLeftRayOmegaOne,ConcentricCircles,ConvergingSequenceNonHausdorff,
  CountableBouquetOfCircles,CountableComplementExtension,DeletedDiameter,DeletedDieudonnePlank,DeletedDiscs,
  DeletedRadius,DeletedSequenceOfIntervals,DieudonnePlank,DoubleOriginPlane,EverywhereDoubledLine,
  FortissimoSierpinski,GolombSpace,HalfDisc,InfiniteCage,IntegerBroom,IrrationalSlope,IrregularLattice,
  KatetovSubspace,KirchSpace,KnasterKuratowskiFan,LongCircle,ModifiedTelophase,NestedAngles,NestedRectangles,
  OmegaOnePlusOneDoubledEndpoint,OmegaOnePlusOnePlusReverseOmega,PostOfficeMetric,RadialInterval,RadialMetric,
  RadialPlane,RationalTangentDisc,RealExtensions,RealProjectivePlane,RealsCocountablePoint,ScottArensSquare,
  SimplifiedArensSquare,StrongParallelLine,StrongUltrafilter,Telophase,ThomasPlank,TwoLimitLattice,
  WheelDetachedSpokes}.lean`, `Theorems/{ClosedDiscreteContinuum,ClosedRayTopologies,ClosuresMeet,
  CollapseQuotient,CompletelyMetrizableUnion,DeletedProduct,Dowker,ExtremallyDisconnectedDense,
  OnePointCompletelyNormal,OrderSeqCompact,PlaneBaire,SeparatedSets,Submetrizable,TwinPoints}.lean`; additions to
  `Operators/{OpenExtension,ProductTransfers}.lean` and `Theorems/Category.lean`. The wheel without its hub
  is deferred (`staging/spaces/wheel-without-hub/`, `Wip/WheelWithoutHub.lean`). Research and parcels in
  `notes/grid-completion/batch-3/`.
- **Grid completion, state (2026-11-30):** 57 source spaces (π-Base spaces and book examples with no π-Base
  counterpart) are not yet imported (`remaining --all`); the plan, the per-space classes and the batches
  after batch 3 are in `notes/grid-completion/plan.md` (with `spaces.csv`, `cells-*.csv`).
- **Open problems:** four, all shown on the site: Nyikos's Problem 1 and Vaughan's question (from the
  literature; they ask the open combinations of the third and fifth studies), and two questions of our own
  asking the grid's five open cells: whether the Franklin–Rajagopalan space, its initial part and that part's
  sum with the countably infinite discrete space are completely normal
  (`franklin-rajagopalan-complete-normality`), and whether the countable power of the Franklin–Rajagopalan
  space, and that power's sum with the one-point compactification of the rational sequence topology, are
  normal (`franklin-rajagopalan-power-normality`). These cells decide no combination of any study.
- **The empty space counts as connected.**
- **Grid rule:** a core set of validated properties and spaces, with the grid completed whenever
  one is added (see "The canonical layer").
- **Inspiration:** Tao's Equational Theories Project: exhaustive resolution,
  Lean as ground truth, and a dashboard of open questions.

## Commands

```sh
uv sync
uv run pytest                                          # unit tests + data-integrity tests
uv run python -m topology_by_example.check             # validate steen-seebach-2e (the default)
uv run python -m topology_by_example.check --source pi-base   # validate the pi-Base snapshot + deduction
uv run python -m topology_by_example.compare_pibase [--format text|csv|json] [-o FILE]
uv run python -m topology_by_example.compare_pibase --write-disagreements   # re-pin after reviewing changes
uv run tools/import_pibase.py [--check --import-date D]   # (re)import pi-Base from work/pi-base/data
uv run python -m topology_by_example.check --source steen-seebach-2e --strict --fill-in
uv run python -m topology_by_example.export [--source ID] [--format csv|json] [-o FILE]
uv run python -m topology_by_example.compare A B [--format text|csv|json] [-o FILE]   # any two chart layers
uv run tools/assemble_charts.py --source ID [--check]  # rebuild (or verify) charts/*.csv
uv run python -m topology_by_example.content check     # validate content/, grid, slices, source differences
uv run python -m topology_by_example.content decide --slice s1 --row 101101   # or by literals, one per property:
uv run python -m topology_by_example.content decide --slice s1 --row first-countable,~second-countable,separable,lindelof,~metrizable,t2
uv run python -m topology_by_example.content table --slice s1 [--format json] # every row with its result
uv run python -m topology_by_example.content status --slice s1                # status roll-up (JSON)
uv run python -m topology_by_example.content grid [--format json]             # every space x property cell
uv run python -m topology_by_example.content space sorgenfrey-plane           # a derived row with derivations
uv run tools/gen_content_check.py [--check]            # regenerate (verify) the Lean checks of content/ and the slices
uv run tools/gen_mathlib_crosswalk_check.py [--check]  # regenerate (verify) the Lean check of the Mathlib crosswalk
uv run python -m topology_by_example.enumerate --preset S1 -o work/enumerate/S1.txt   # exploratory
uv run python -m topology_by_example.frontier --max-size 6 -o work/frontier/frontier-size6.txt   # minimal unresolved combinations
uv run python -m topology_by_example.remaining --pibase S000063 [--book N] [--assume p,~q] [--format json]   # what remains for a space
uv run python -m topology_by_example.remaining <space-id>      # the same for a space in content/ or staged
uv run python -m topology_by_example.remaining --all           # progress report over every space and source space
uv run python -m topology_by_example.remaining --gaps [--properties p,P000022]   # π-Base theorems that would pay
uv run tools/new_space.py <id> --name "…" --pibase S…          # scaffold staging/spaces/<id>/ (+ Lean stub in Wip/)
uv run tools/new_space.py <id> --check | --promote             # check a staged space; move it into content/
uv run tools/new_space.py <id> --family F --hypothesis c --witness X=ℕ --example "the natural numbers"   # a member
uv run tools/new_space.py <id> --new-family --name "…"         # scaffold a new family in staging/families/<id>/
uv run python tests/big_fixture.py OUT_DIR                     # synthetic 230 x 44 x 600 tree (with families), for timings
uv run python -m topology_by_example.site build [--out DIR] [--strict]   # the static site (default _site/); Lean-verified results only
uv run python -m topology_by_example.site build --drafts --out _site_drafts   # local review build, with unformalised material
uv run python -m topology_by_example.site serve [--build] [--port N]   # preview at http://127.0.0.1:8000/_site/index.html
(cd lean && lake exe cache get && lake build)          # build the Lean library (never Mathlib from source)
(cd lean && lake lint)                                 # environment linters (docBlame, simpNF, ...)
```

`tests/test_data_integrity.py` runs over every `charts` layer in
`data/sources/` (and checks the index of layers). For each it checks validation,
that only known disagreements occur, and that
`assemble_charts.py --source <id> --check` passes. `tests/test_pibase_data.py`
validates the pi-Base snapshot and checks that deduction finds no contradiction
and that the counts match `snapshot.yaml`. When `work/pi-base/data` is present
at the recorded commit, it also checks that the importer reproduces the
snapshot exactly. It validates the crosswalk and checks the pinned
disagreements. `tests/test_content_data.py` checks the real `content/`: validity
against the sources and crosswalks, grid completeness, every slice check, the pinned source
differences, and that the generated `ContentCheck.lean` is up to date. `tests/test_site.py` (fixture) and
`tests/test_site_data.py` (the real site) test the site. Unit-test fixtures in `tests/fixtures/` (and the variants
built by `tests/study_fixtures.py`) are synthetic toy data, never book or π-Base data.

## Lean

The Lean 4 project is in `lean/` (library `TopologyByExample`; see `lean/README.md`). It pins
Mathlib to commit `d747d5237e0ed5c590edf2e8a9bf17702373c0a4` (2026-11-29) with toolchain
`leanprover/lean4:v4.37.0-rc1`. Build from `lean/` with `lake exe cache get`, then `lake build`.
**Never build Mathlib from source**: always use the prebuilt cache. Lean code follows Mathlib's
style and naming conventions, and its standard linter set is enabled. `lake build` checks three generated
files: `Crosswalk/MathlibCheck.lean` (the Mathlib crosswalk), `Generated/ContentCheck.lean`
(every `lean`-status item of `content/`) and `Generated/SliceCheck.lean` (each formalised slice's
data against `content/`, the Lean algorithm against Python's `decide` on every row, and the
correctness and completeness theorems the slice's `lean` field names). It must pass with no errors
and no warnings. `lake build` applies the syntax linters (line length, headers, style); `lake env
lean File.lean` does not. Before calling a build warning-free, rebuild our library from scratch
(`rm -rf lean/.lake/build`; Mathlib's cache is elsewhere and untouched): an incremental build once
hid header warnings that a clean one showed. `lake lint` runs the environment linters
(`docBlame`, `simpNF`, ...), which `lake build` does not, and must pass too.

**Slice algorithm in Lean.** `Slices/Basic.lean` and `Slices/Horn.lean` are the generic framework:
properties `P : Fin n → SpaceProperty`, rows `Fin n → Bool`, Horn clauses, `SliceData` (clauses in
priority order, base rows, top space), witness expressions `Expr` (binary trees over the base spaces,
`Expr.base` and `Expr.node`; the node carries no operation) and the algorithm `SliceData.solve`. A tree is
evaluated by a `Combinator`, `.sum` or `.prod` (`Expr.evalBy`; `Expr.eval` reads every node as the disjoint
sum), for properties conjunctive for it (`SpaceProperty.SumConjunctive`, or `ProdConjunctive`: a product of
nonempty spaces has the property iff both factors do) and admissible base spaces (nonempty, for products).
Its theorems (`not_realises_of_solve_eq_refuted`, `realises_of_solve_eq_witness`, `solve_correct`,
`exists_realises_iff_consistent`; for any combinator `Outcome.CorrectBy`, `solve_correct_by`,
`exists_realises_iff_consistent_by`, and for products `solve_correct_prod`,
`exists_realises_iff_consistent_prod`, `ncard_setOf_realises_prod`) assume valid clauses, conjunctive
properties, a base library and the decidable `SliceData.Covers` (proved by `decide`). `Slices/S1.lean` instantiates it for S1
for any base library `S1.BaseSpaces`; `Slices/S1/Complete.lean` supplies the library from the space
files and states the unconditional results, `S1.solve_correct_library` and
`S1.exists_topCat_realises_iff_consistent` (named in `content/slices/s1.md`'s `lean` field). Name a
slice's module `Slices/<Id>.lean` (`s1` → `S1`), or give the slice a `lean_name` (the compactness study is
`Slices/S2.lean`), so the generator checks it. `Slices/S2.lean` instantiates the framework for the second
study for any `S2.BaseSpaces`; `Slices/S2/Complete.lean` supplies the library and states the unconditional
results, `S2.solve_correct_library` and `S2.exists_topCat_realises_iff_consistent` (named in
`content/slices/compactness.md`'s `lean` field), and `S2.ncard_setOf_realisable` (22). The study of the
separation axioms is `Slices/S4.lean` and `Slices/S4/Complete.lean` (`S4.solve_correct_library`,
`S4.exists_topCat_realises_iff_consistent`, `S4.ncard_setOf_realisable`: 19 of 512), named in
`content/slices/separation.md`'s `lean` field; the separation axioms' general theorems are in
`Theorems/Separation.lean`, products in `Operators/Product.lean`, the invariance of every property under
homeomorphism and the characterisation of spaces with at most one point in
`Theorems/HomeomorphInvariance.lean`, and the new spaces in `Spaces/` (`Mysior`,
`IndiscretePair`, `CofiniteNat`, `NonUrysohn`, ...). The connectedness study is `Slices/S6.lean` (with
`S6.prodConjunctive`; `S6.solve_correct` reads witnesses as products) and `Slices/S6/Complete.lean`
(`S6.solve_correct_library`, `S6.exists_topCat_realises_iff_consistent`, `S6.ncard_setOf_realisable`: 41 of
1024), named in `content/slices/connectedness.md`'s `lean` field; its general theorems are in
`Theorems/Connectedness.lean` (with `PathPreconnectedSpace`, path connectedness without nonemptiness),
`Theorems/Indiscrete.lean` and `Theorems/SierpinskiContinuum.lean` (Sierpiński's theorem on countable
partitions of continua, `IsPreconnected.subsingleton_setOf_inter_nonempty`), and its new spaces include
`Spaces/CombSpace`, `Spaces/ConeLexicographicSquare`, `Spaces/CofiniteReal`, `Spaces/TwoLimitSequence`
and `Spaces/UnitInterval`.
The generated per-row table checks use `decide +kernel` (plain `decide` exceeds the recursion limit at 512
rows). A slice's `lean` field
may also name its `count` theorem (the number of realised rows), checked like the others.

**Studies with open rows.** `Slices/Open.lean` extends the framework to a study whose rows include
some an open problem asks about: `SliceData.solveExcept` sets them aside (answering `open`), with
`solveExcept_correct`, completeness outside them, completeness given spaces for them, and bounds on the
number of realised rows. `Slices/S3.lean` instantiates it for the merged study (`S3.openRows`, the two rows
of Nyikos's question); `Slices/S3/Complete.lean` supplies the eighteen base spaces and states the
unconditional results (`S3.solve_correct_library`, `S3.exists_topCat_realises_iff_consistent` outside the
open rows, `S3.ncard_setOf_realisable_mem_library`: between 86 and 88); `Slices/S3/Conditional.lean` proves
completeness and the count of 88 under `𝔱 = ℵ₁` and under CH, each axiom an explicit hypothesis (named in
the study record's `conditional` field and checked by `SliceCheck.lean` with the axiom statements as
hypotheses). The study of metrizability, normality and compactness is `Slices/S5.lean` (four open rows,
`S5.openRows`), `Slices/S5/Complete.lean` (nineteen base spaces, Vaughan's space among them;
`S5.solve_correct_library`, `S5.exists_topCat_realises_iff_consistent` outside the open rows,
`S5.ncard_setOf_realisable_mem_library`: between 118 and 122) and `Slices/S5/Conditional.lean` (under `𝔱 = ℵ₁`
and under CH: completeness outside the two non-normal open rows `S5.nonNormalOpenRows`,
`S5.exists_topCat_realises_iff_consistent_of_towerNumber` and `..._of_ch`, and
`S5.ncard_setOf_realisable_mem_of_towerNumber`: between 120 and 122; the record's `conditional` entries name
them, with `except`; `S5.exists_realises_nonNormalOpenRows_iff_t2` reduces the two non-normal open rows
to the Hausdorff form of Vaughan's question). Its new theorems include `Theorems/CountablyCompactRegular.lean` (first countable,
countably compact Hausdorff spaces are regular), `Theorems/PlankNotNormal.lean` (the plank argument for
non-normal products), `Theorems/SeparationQuotient.lean` (what the T₀ quotient inherits; normal iff its
quotient is) and `Theorems/Katetov.lean`; its new spaces
`Spaces/VaughanSpace` (first countable, countably compact, Hausdorff, not normal, in ZFC),
`Spaces/LeftRay` and the Franklin–Rajagopalan variants (`FranklinRajagopalanInitial`, `...Point`,
`...Plank`, `...Sums`).

**The property phase.** The definitions of the grid's later properties (functionally Hausdorff,
semiregular, pseudocompact, locally relatively compact, countably paracompact, ultraconnected, strongly
connected, totally path disconnected, scattered, has an isolated point, sequentially discrete), regular open
sets, the subsingleton and indiscrete instances and the tactic `subsingleton_space` (side conditions of
spaces with at most one point) are in `Theorems/GridProperties.lean`; their invariance under homeomorphism
in `Theorems/HomeomorphInvariance.lean`. Their theory: `Theorems/SeparationVariants.lean`,
`Theorems/CompactnessVariants.lean`, `Theorems/Paracompactness.lean` (with Jones's lemma for countable
paracompactness and one direction of Ishikawa's characterisation), `Theorems/Category.lean` (Baire spaces,
second category, complete metrizability), `Theorems/ConnectednessExtremes.lean`,
`Theorems/Disconnectedness.lean`, and the countable chain condition along maps in
`Theorems/CountableChainCondition.lean`. Their transfers are with the other transfers in
`Operators/{Sum,Product,CountablePower,OnePoint,ClosedExtension}.lean`, and each space's values in its file
under `Spaces/` (the cofinite family's in `Theorems/CofiniteTopology.lean`; the empty and one-point spaces'
in `Theorems/Category.lean`). The instances of `Theorems/CompactnessVariants.lean` make local relative compactness and weak local
compactness imply each other under R₁, a cycle that instance search handles, as Mathlib's for
`LocallyCompactSpace`.

**`Wip/`, the holding directory.** When several agents write Lean for a study in parallel, put the
new files under `lean/TopologyByExample/Wip/` (module `TopologyByExample.Wip.<Name>`): the library
root does not import it, so `lake build` does not build it (build a file with `lake build
TopologyByExample.Wip.<Name>`), and the site does not present it among the Lean pages
(`lean_pages.HOLDING_DIRS`). When the study is integrated, move each file to its final place with
`git mv`, rename its module, add it to `lean/TopologyByExample.lean` and `lean/README.md`, and remove
the directory once it is empty. At present it holds only `WheelWithoutHub.lean`, the stub of a row
deferred from batch 3.

## Git

Commit each coherent unit of work directly to `main` as it lands (a checkpoint), without asking,
unless the session's instructions say otherwise; never push unless asked.

## Licensing

See `LICENSING.md`. Code (`lean/`, `src/`, `tests/`, `tools/`) is Apache-2.0; prose (including the bodies of `content/`) is
CC BY 4.0; our own data (including `content/` front matter) is Apache-2.0 or CC BY 4.0 at the user's option.

- New Lean files get Mathlib's header: `Copyright (c) 2026 David R. MacIver. All rights reserved.` / `Released under
  Apache 2.0 license as described in the file LICENSE.` / `Authors: David R. MacIver` (human only; the AI
  disclosure goes in the module docstring, see "AI authorship"). New Python files need no header.
- Anything derived from pi-Base content (values, names, proof references) stays CC BY 4.0 with attribution per
  `data/sources/pi-base/NOTICE.md`.
- Code copied or adapted from other projects must be listed in `LICENSING.md` (source, licence, changes made).
- Never reproduce the books' text; bare facts only.
