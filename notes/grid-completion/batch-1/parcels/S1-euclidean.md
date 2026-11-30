# Parcel S1: the real line, the interval [0,1), the plane, the closed half-plane

Brief for one agent. Size: **small–medium** (4 rows, 5 easy proofs, 6–8 results). Depends on: the property
phase being integrated; parcel R for checking the two products before `real-line` and `half-open-interval`
are promoted. Starts at once. Parcel S3 uses `real-line` (ℝ^ω).

Read: `CLAUDE.md`; `content/README.md` ("Spaces", "Values", "Results", "Adding a space"); `content/STYLE.md`;
`notes/grid-completion/batch-1/research.md` §1 (the rows `real-line`, `half-open-interval`, `plane`,
`closed-half-plane`; table of §1.2), §1.3 and §4; for the genre, `content/spaces/unit-interval/`.

## How to work

1. Worklist: `uv run python -m topology_by_example.remaining --pibase S000025` (and S000210, S000176,
   S000225). Sources are predictions, not facts.
2. Scaffold: `uv run tools/new_space.py real-line --pibase S000025 --lean-type "ℝ"`;
   `uv run tools/new_space.py half-open-interval --pibase S000210 --lean-type "Set.Ico (0 : ℝ) 1"`;
   `uv run tools/new_space.py plane --pibase S000176 --construction "product(real-line, real-line)"`;
   `uv run tools/new_space.py closed-half-plane --pibase S000225 --construction "product(real-line, half-open-interval)"`.
   (Names: "Real line", "Interval [0, 1)", "Euclidean plane", "Closed upper half-plane"; `forms.subject`
   for the two arguments, which constructions name.) The scaffold writes `staging/spaces/<id>/` and a Lean
   stub `lean/TopologyByExample/Wip/<Name>.lean` per space; keep one Wip file per space.
3. Write the records in `staging/spaces/<id>/` (definition and description to STYLE.md, one value file
   per asserted value, results), the Lean in the Wip files, and check with
   `uv run python -m topology_by_example.remaining <id>` and `uv run tools/new_space.py <id> --check` until
   no cell is unsettled. Do not promote; do not edit `content/` or generated files.

## Values to assert (everything else is derived; research §1.3)

| row | value | proof |
|---|---|---|
| real-line | completely metrizable, σ-compact, weakly locally compact, ¬compact, path connected, locally path connected | `lean: instance` each (verified by instance search: `IsCompletelyMetrizableSpace ℝ`, `SigmaCompactSpace ℝ`, `LocallyCompactSpace ℝ` gives WLC, `NoncompactSpace ℝ`, `PathConnectedSpace ℝ`, `LocallyPathConnectedSpace ℝ`); write the term where a class must be converted (e.g. ¬compact from `NoncompactSpace`) |
| half-open-interval | metrizable (instance), σ-compact, weakly locally compact, ¬compact, path connected, locally path connected | none of the last five is found by instance search: short proofs (union of [0, 1 − 1/n]; [0, b] neighbourhoods; not closed in ℝ; convex; convex basic neighbourhoods with `LocallyPathConnectedSpace.of_bases`). Completely metrizable is then derived |
| plane, closed-half-plane | nothing | rows from the product transfers |

Also record side conditions: `nonempty` (and `nontrivial` if a theorem you rely on needs it) with `lean: instance`.

## Results (own theory; research §4)

Attempt, in this order, and stop at what is cheap: real line: connected subsets are exactly the intervals
(`isPreconnected_iff_ordConnected`), not a countable union of nowhere dense sets (hence uncountable),
contractible (instance); plane: the plane minus a point is path connected
(`isPathConnected_compl_singleton_of_one_lt_rank`), hence not homeomorphic to the line, and ℝ × ℝ ≅ ℂ;
[0,1): homeomorphic to [0, ∞), its one-point compactification is [0,1]
(`OnePoint.equivOfIsEmbeddingOfRangeEq`, medium), not homeomorphic to ℝ; closed half-plane: homeomorphic
to ℝ × [0, ∞), closed in the plane. Optional (medium): every open subset of ℝ is a countable disjoint union
of open intervals. Each result is a record `results/<id>.md` whose statement says exactly what its Lean
declaration says.

## Done when

Each row's `--check` reports no unsettled cell (the products once parcel R has landed or their arguments
are promoted); the Wip files build clean (`cd lean && lake build TopologyByExample.Wip.<Name>`, no
warnings, no `sorry`, standard axioms); hand back per row: value → declaration, results → declaration,
any source disagreement found. Commit your staging and Wip files to `main` as checkpoints, with the
session's trailer.
