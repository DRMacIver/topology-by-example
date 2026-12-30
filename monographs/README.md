# The *Topology by Example* Monograph Series

This directory holds the LaTeX sources, shared styling (`preamble.tex`), and
series build tooling (`build.py`) for the *Topology by Example* monographs.

## Layout

- `monographs/<NN>-<slug>/` — numbered volumes in the *Topology by Example*
  series (`status: series`, `volume: <N>` in `monograph.yaml`).
  - **Volume 1:** `01-separation-connectedness-covering/` —
    *Topology by Example 1: Separation, Connectedness, and Covering*.
  - **Volume 2:** `02-compact-hausdorff/` —
    *Topology by Example 2: Compact Hausdorff Spaces*.
  - **Volume 3:** `03-finite-t0-spaces/` —
    *Topology by Example 3: Finite T0 Spaces*.
  - **Volume 4** is [*Cardinal Functions of Topological Spaces*](04-cardinal-functions/).
  - **Volume 5:** `05-set-theoretic-universes-for-topology/` —
    *Topology by Example 5: Set-Theoretic Universes for Topology* (subsuming
    and replacing the former companion work *Set Theory by Example*).
- `monographs/companions/<slug>/` — standalone companion monographs
  (`status: companion`, no `volume` field) providing shared mathematical
  foundations for the series (currently empty since *Set Theory by Example*
  was subsumed into Volume 5).
- `monographs/wip/<slug>/` — unnumbered work-in-progress monographs
  (`status: wip`, no `volume` field). WIP monographs are still versioned and
  dated, but are expected to be split, merged, or deprecated as work evolves
  (see `wip/README.md`).
- `monographs/preamble.tex` — shared `memoir` / Palatino / `cleveref` styling
  and mathematical notation macros.
- `monographs/build.py` — series-aware builder and generator freshness checker.

## Versioning Policy

Every monograph carries an explicit Semantic Version (`MAJOR.MINOR.PATCH`) and
ISO publication date (`YYYY-MM-DD`) in its `monograph.yaml`:

- **`0.x.y`** — pre-1.0 drafts under active review and revision.
- **`MAJOR` (`X.0.0`)** — changes to the property set, definitions/conventions,
  or chapter/part restructuring that changes numbering.
- **`MINOR` (`X.Y.0`)** — mathematical content changes within the same scope
  and structure (e.g., moving a conditional row into ZFC, simplifying the
  witness basis, replacing a construction, or adding/sharpening a theorem).
- **`PATCH` (`X.Y.Z`)** — editorial, typographical, cross-reference, layout, or
  citation improvements leaving mathematical claims unchanged.

**Branch rule:** Do not bump version numbers repeatedly during development on a
branch. Keep the version number stable throughout branch development and bump it
at most once for a merge to `main`.

## Authorship and Licence

Monographs in this series have no human author: their exposition, organisation,
and prose are AI-generated under the direction and planning of David R. MacIver.
The theorems, witnesses, and exclusion claims reported as verified are backed by
machine-checked Lean 4 proofs in `lean/`; the surrounding expository prose and
contextual remarks are not mechanically checked and are not reviewed line by
line by a human.

- Prose (`chapters/`, `main.tex`, `preamble.tex`): CC BY 4.0, Copyright © 2026 David R. MacIver.
- Build and table-generation scripts (`build.py`, `generate.py`): Apache 2.0.

## Bibliography

Each monograph's `generated/references.bib` holds only the entries of
`data/sources/index.yaml` that the monograph cites (every key of a `\cite`-style
command or `\nocite` in its hand-written and generated TeX, via
`src/topology_by_example/monograph_bib.py`); `extra_refs.bib` supplies further
entries by hand. Adding an uncited source to `data/sources/index.yaml` therefore
changes no monograph. A cited key found in neither place is an error from
`generate.py` (and so from `build.py --all --check`), and `\nocite{*}` is
rejected. Citing a source adds its entry on the next `generate.py` run.

## Building Locally

Requires TeX Live (`pdflatex`, `bibtex`, `memoir`, `newpx`, `aliascnt`, `tikz`,
`tcolorbox`, `cleveref`, `booktabs`, `longtable`) and `uv`.

```sh
# Verify generated LaTeX/BibTeX files for every monograph are up to date
uv run python monographs/build.py --all --check

# Build all monographs to work/monographs/<id>.pdf
uv run python monographs/build.py --all --out-dir work/monographs

# Build a single volume (regenerating tables first)
uv run python monographs/build.py 01-separation-connectedness-covering

# Build the static site with all compiled monographs linked and published
uv run python -m topology_by_example.site build --strict --out _site --monographs-dir work/monographs
```
