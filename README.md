# Topology by Example

A formalized, modernized and expanded version of Steen & Seebach's
*Counterexamples in Topology*, intended for eventual online publication.

The long-term aim is a "complete theory" of topology over a set of binary
properties: for any partial assignment of true/false to those properties, the
project should contain either an example space realising it or a proof that no
such space exists. Later, the same for cardinal invariants.

The real product is two bodies of knowledge:
- **studies of individual spaces:** which properties hold, with justification,
  and for a property independent of ZFC, exactly which set-theoretic conditions
  decide it;
- **theorems relating properties:** each with the set-theoretic axioms it needs.

The familiar space × property table (true / false / independent) is an index
derived from these, not the end product.

This project is primarily AI-authored: it is written by Claude, Anthropic's AI model,
working under the direction of David R. MacIver, who reviews it and is responsible for it.

## Layout

```
data/
  sources/                 source layers: extractions from published books, pi-Base snapshot
    index.yaml             bibliography; each entry has a kind (charts / pi-base / reference)
    pi-base/               pinned snapshot of the pi-Base database (CC BY 4.0; see its NOTICE.md)
    steen-seebach-2e/      Counterexamples in Topology, 2nd ed. (1978; Dover reprint), the only
                           edition used
      properties.yaml, spaces.yaml, charts.yaml
      charts/              chart CSVs, generated from transcription/
      transcription/       two independent readings of each chart page + adjudications
      known_inconsistencies.yaml   cross-chart disagreements that are in the print
  crosswalks/
    steen-seebach--pi-base/  our mapping of the book's examples and properties to pi-Base,
                           and the pinned list of disagreements between them
    steen-seebach--mathlib/  our mapping of the book's properties, implications and examples
                           to Mathlib declarations; the YAML is checked by `lake build`
    content--sources/      pinned differences between content/ and the sources
content/                   the canonical layer: our properties, spaces, operators, theorems,
                           axioms, slices and open problems (Markdown + YAML front matter; see
                           content/README.md)
lean/                      Lean 4 project (TopologyByExample) on a pinned Mathlib (see lean/README.md)
notes/                     working notes from finished studies (not maintained; see notes/README.md)
src/topology_by_example/   Python tooling (load, validate, export, compare; pi-Base
                           loader, deduction engine, crosswalk, compare_pibase;
                           content/slices: the canonical layer; enumerate: SAT projection
                           of pi-Base's theory, exploratory; site: the static site generator)
tools/                     standalone scripts (PEP 723; `uv run tools/<script>.py`):
                           chart_images_2e.py (page images, cell crops,
                           template reading), assemble_charts.py (builds
                           charts/ from transcription/), import_pibase.py (imports
                           a pi-Base snapshot from a local clone), gen_content_check.py
                           and gen_mathlib_crosswalk_check.py (generate the Lean checks)
tests/                     pytest suite (synthetic fixtures + data-integrity checks)
_site/                     the generated static site (gitignored; built by topology_by_example.site)
```

The source layers are evidence. They record bare facts from the books (names,
numbering, which space the charts say has which property), faithful to the
print including its dashes, blanks and inconsistencies, so that our own
canonical layer can cite them. All prose is our own. A layer is never
patched from another source.

The `pi-base` layer is a pinned snapshot of <https://github.com/pi-base/data>,
converted by `tools/import_pibase.py`. pi-Base's data is licensed under CC BY
4.0, so unlike the books its text is reproduced in full, with attribution
(`data/sources/pi-base/NOTICE.md`). Every source value, book or pi-Base, is
a claim with provenance. The crosswalk in `data/crosswalks/` maps the book to
pi-Base by concept, and `compare_pibase` lists where they disagree; those
disagreements are pinned. Contributions back to pi-Base need the project
owner's own review: pi-Base's AI policy closes unedited AI output.

The reference charts were transcribed twice independently: once by vision
reading and once by template matching. Every cell where the two readings differ
was settled against the page image and recorded in `adjudications.csv`. The chart
CSVs are then assembled from these files by `tools/assemble_charts.py` and are
never edited by hand. Cells are `1`, `0`, `-` (the book prints a dash: not
applicable), empty (blank in the book), or `?` (unreadable in our scan).

## The canonical layer

`content/` holds our own definitions, space studies and theorems (schema in
[`content/README.md`](content/README.md)). Every theorem and directly asserted value has a
verification status: `claimed` (from sources), `proved` (a full prose proof) or `lean`
(checked in Lean against Mathlib). Values that follow from others by our theorems are never
stored; the tools derive them, with derivations. The space × property grid must be complete:
adding a space means settling it on every property, and adding a property means settling it on
every space (an unsettled cell is an explicit, documented open question). For each cell the tools
show what π-Base and the book say, and every disagreement is pinned with a note.

Four studies are published, each with its decision procedure proved correct in Lean, and complete
apart from the combinations an open problem asks about: S1 (first countable, second countable, separable, Lindelöf, metrizable, Hausdorff; 20 of
64 combinations occur), the compactness study (compact, σ-compact, Lindelöf, countably compact,
sequentially compact, weakly locally compact, Hausdorff; 22 of 128) and their merger, the
eleven-property study of countability, metrizability and compactness. In the merged study 86
combinations occur in ZFC, 17 minimal impossible combinations rule out all but 88, and the
remaining two are open: they are Nyikos's Problem 1 (a first countable, separable, countably
compact, noncompact Hausdorff space in ZFC). Both occur if the tower number 𝔱 is ℵ₁, in
particular under the continuum hypothesis, and that conditional completeness is proved in Lean
too. The fourth study, of the separation axioms (T₀, T₁, Hausdorff, Urysohn, regular,
completely regular, normal, completely normal, perfectly normal, with no separation axiom built
into another), is complete in ZFC: 19 of 512 combinations occur, from ten basic examples, and ten
minimal impossible combinations rule out the rest. With it the grid has 27 spaces and 19
properties; its three open cells (normality questions about the Franklin–Rajagopalan space and its
countable power) are each asked by an open problem. For each study an algorithm answers every combination with either the smallest implication
refuting it or a disjoint sum of basic examples realising it, and a slice check verifies every
answer. `tools/gen_content_check.py` turns the `lean`-status content into Lean files that `lake
build` checks.

## The site

The published site is generated from `content/` by `topology_by_example.site` (templates and
static assets in `src/topology_by_example/site/`): a front page presenting each published study (its summary, its minimal
impossible combinations, its open combinations and a "decide a combination" control), a page for
every property, space, theorem, operator, axiom, open problem and study (the study's page lists the
combinations that occur, each with an example, and what is known beyond ZFC),
the full grid, an errata page tracking where the sources disagree with us or with each other, and an
About page. Every page is computed from the content. **The site lists only what has been proved in
Lean; unformalised content never appears in a publishing build** (the build prints what it left out;
`--drafts` shows it, labelled, for local review only). Mathematics is typeset by MathJax, vendored with
the site, so the built site is self-contained: it makes no requests to other hosts and works offline.

## Development

Requires [uv](https://docs.astral.sh/uv/).

```sh
uv sync
uv run pytest
uv run python -m topology_by_example.check [--source steen-seebach-2e]   # validate a source (default: the book)
uv run python -m topology_by_example.check --strict   # also fail on unlisted cross-chart disagreements
uv run python -m topology_by_example.check --fill-in  # list cells one chart gives and another leaves blank
uv run python -m topology_by_example.export --format csv -o merged.csv   # merged claim per (space, property)
uv run python -m topology_by_example.compare A B   # cell-by-cell differences between two chart layers
uv run tools/assemble_charts.py --source steen-seebach-2e --check   # charts/ up to date with transcription/
uv run python -m topology_by_example.check --source pi-base          # validate the pi-Base snapshot
uv run python -m topology_by_example.compare_pibase   # book vs pi-Base
uv run tools/import_pibase.py        # refresh pi-Base from work/pi-base/data (see data/sources/pi-base/README.md)
uv run tools/gen_mathlib_crosswalk_check.py [--check]   # regenerate (verify) the Lean check of the Mathlib crosswalk
uv run python -m topology_by_example.content check   # validate content/, the grid and the slices
uv run python -m topology_by_example.content decide --slice s1 --row 101101   # run the slice algorithm
uv run python -m topology_by_example.content table --slice s1   # every row of a slice
uv run python -m topology_by_example.content status --slice s1  # status roll-up (JSON)
uv run python -m topology_by_example.content grid    # every space x property cell, with sources
uv run tools/gen_content_check.py [--check]   # regenerate (verify) the Lean checks of content/ and the slices
uv run python -m topology_by_example.enumerate --preset S1   # exploratory: pi-Base's theory projected by SAT
uv run python -m topology_by_example.site build   # generate the static site into _site/ from content/
uv run python -m topology_by_example.site serve   # preview it locally
(cd lean && lake exe cache get && lake build)   # build the Lean project: checks the Mathlib crosswalk and content/
(cd lean && lake lint)               # the environment linters
```

## Licence

Code is Apache-2.0, prose is CC BY 4.0, our data is dual-licensed, and the pi-Base snapshot is CC BY 4.0. See [LICENSING.md](LICENSING.md).
