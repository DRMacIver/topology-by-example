# Working notes

**Notes written before 2026-11-30's guide split cite sections of `CLAUDE.md` ("AI authorship", "Git", the Lean
section, `Wip/`, ...) that now live in [`AGENTS.md`](../AGENTS.md) and [`docs/agents/`](../docs/agents/).**

**2026-11-30: the two one-point extensions were renamed to the book's names.** The construction
whose new point lies in every nonempty open set (`X` a closed subspace; Steen and Seebach,
Example 12) is now the *closed extension* (`closed-extension`, Lean `ClosedExtension`), and the one
whose new point has only the whole space as a neighbourhood (`X` an open subspace; Example 16) is
now the *open extension* (Lean `OpenExtension`). Notes written before that date use the old,
reversed names (`open-extension`, `omega-one-open-extension`, `OpenExtension` for the first;
`ClosedExtension` for the second).

Research notes, build plans and hand-off files written by agents while the studies were built.
They are **working notes**: not reader-facing, not part of the canonical layer, and not maintained.
They may be stale relative to `content/` and `lean/`, which are authoritative wherever the two
differ. Each note opens with a one-line status. Keep them for the record; do not cite them from
`content/`.

| Path | What it is | Status |
|---|---|---|
| [`artinian/`](artinian/README.md) | All 312 properties under the Artinian assumption, with an individual lookup, exclusion theorems and construction replay. | Classified, with explicit cardinal conditions. |
| [`partitions/`](partitions/README.md) | Partition topologies on all 312 properties, with block constructions and lookup by signed properties. | Classified, including relative independence. |
| `slice-2-compactness-research.md` | Research for the second study (compactness): candidate properties, witnesses, the base spaces, and the first look at merging it with S1 (which meets Nyikos's problem). | Finished: the study is published (`content/slices/compactness.md`). |
| `slice-2/` | Scripts (`closure.py`, `base.py`) and data (`zfc_base_rows.csv`) for the closure and base rows of the merged eleven-property study; `lean-worklist.md`, the Lean work list for the compactness study. | Finished. |
| `merged-study/` | Build plan (`plan.md`), analysis scripts and tables, and the hand-off files of each Lean parcel (`parcels/`) for the merged study of countability and compactness. | Finished: published as `content/slices/countability-and-compactness.md`. |
| `separation-study/` | Research (`research.md`), analysis script and tables, and the parcels (`parcels/`) for the study of the separation axioms. | Finished: published as `content/slices/separation.md`. |
| `highlights-study/` | Research (`research.md`, with the property-set variants it compared in the subdirectories and `variants.csv`), `vaughan-search.md` (Vaughan's paper and two side questions), analysis script, and the parcels (`parcels/`) for the study of metrizability, normality and compactness. | Finished: published as `content/slices/metrizability-normality-compactness.md`. |
| `connectedness-study/` | Research and the design of product witnesses (`research.md`), analysis script and tables, and the parcels (`parcels/`) for the connectedness study. | Finished: published as `content/slices/connectedness.md`. |
| `compact-hausdorff-study/` | Ambient 28-property Compact Hausdorff study config (`study.yaml`), verified ZFC witness list (`witnesses.txt`), and the `v0.3.0` pause & handoff note (`handoff-v0.3.0.md`: state, reusable Lean infrastructure, dead ends/caveats, exact 49-triple frontier, and next directions). | Paused at `v0.3.0` (`340/610` resolved; WIP monograph at `monographs/wip/compact-hausdorff/`). |
| `countable-chains/` | The countable linear orders with their upper sets as open sets: dictionary, the 17 exclusions (657 rows to 85), and the table of the 85 profiles with their witnesses. | Complete: each of the 85 profiles is realised. |
| `ROADMAP.md` | The state of the project and every outstanding plan. | **Maintained**: the one file here kept current. |
| `grid-completion/` | The plan for completing the grid (`plan.md`, with per-space and per-cell tables and its script), and per phase or batch (`properties/`, `batch-1/` to `batch-3/`) the research note, parcel briefs and hand-backs. | Batches 1–3 and the property phase integrated; batch 4 next (`ROADMAP.md`). |
| `pi-base-gaps/` | What our content has that the pinned π-Base snapshot lacks (`report.md`), with the scripts that produced it. | One-off, stale: regenerate before use. |
| `property-clamping.md` | Which properties, fixed as true or false, leave at most 1000 full profiles, and how each of those was settled. | First pass finished; rerun `property_clamp` when properties are added. |
| `space-results-inventory.md` | Inventory of the Lean results about single spaces, for the pass that wrote `content/spaces/<id>/results/`. | Finished. |

Most scripts here are one-off analysis aids outside the tooling (`src/`,
`tools/`). The [Artinian lookup tests](../tests/test_artinian_profiles.py)
check the decision procedure and the list of exclusions.

These notes were written by AI models working under the direction of David R. MacIver.
