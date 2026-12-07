# Open Problems Survey & Ranked Formal Catalogue

This directory holds the ranked catalogue of open problems in pure topology and project-frontier
conjectures for *Topology by Example*, together with filename-free bibliographic metadata for the
newly acquired open-problem references.

## Files

| File | Description |
|---|---|
| [`RANKED_OPEN_PROBLEMS.md`](RANKED_OPEN_PROBLEMS.md) | Ranked overview of all **744** open problems (64 Tier S, 213 Tier A, 346 Tier B, 121 Tier C), summary tables by domain/tier/logical type/provenance, inventory of the 124 new pure-topology definitions, detailed Tier S profiles, and complete ranked index. |
| [`catalogue.json`](catalogue.json) | Machine-readable ranked catalogue with exact 1-to-1 links (`lean_module`, `lean_name`, `lean_file`, `lean_line`) to Lean 4 statements, provenance, logical type (`Type A (ZFC)`, `Type B (Conditional)`, `Type C (Consistency)`), forcing/axiom notes, and bibliography `source_id`s. |
| [`acquired-books.json`](acquired-books.json) | Filename-free bibliographic metadata for 13 pure-topology and set-theoretic topology reference monographs registered alongside the survey. |
| [`tier3-acquired-references.json`](tier3-acquired-references.json) | Filename-free bibliographic metadata for 127 open-access serials and preprints (*SPM Bulletin*, *QAGT* Part Q, and curated arXiv open-problem surveys). |

## Lean 4 Formalization

All 744 open-problem statements live under `lean/TopologyByExample/OpenProblems/` and are
re-exported by `lean/TopologyByExample/OpenProblems.lean` (imported by the library root
`lean/TopologyByExample.lean`):

- `TopologyByExample.OpenProblems.Definitions` — 124 shared pure-topology predicates, cardinal
  invariants, selection principles, function-space constructions, topological-group predicates,
  continuum/hyperspace predicates, and classical dimension predicates (including
  `CozeroCoveringDimLe` for non-normal Tychonoff spaces).
- `TopologyByExample.OpenProblems.FrontierMined` (119 problems)
- `TopologyByExample.OpenProblems.SetTheoreticFlagship` (74 problems)
- `TopologyByExample.OpenProblems.BetaNatAndUltrafilters` (69 problems)
- `TopologyByExample.OpenProblems.SelectionAndReals` (69 problems)
- `TopologyByExample.OpenProblems.CompactaAndHomogeneity` (62 problems)
- `TopologyByExample.OpenProblems.GeneralAndOrdered` (71 problems)
- `TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces` (79 problems)
- `TopologyByExample.OpenProblems.TopologicalGroups` (73 problems)
- `TopologyByExample.OpenProblems.ContinuaAndDimension` (71 problems)
- `TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions` (57 problems)

Every problem declaration has type `Prop`, compiles cleanly under `lake build --wfail`, and passes
`lake lint` with zero `sorry`s and zero custom axioms.

## Tackling Problems

- **Type A (ZFC)** (625 problems) can be settled by proving `P` or `¬P` in Lean over standard ZFC
  (`propext`, `Classical.choice`, `Quot.sound`).
- **Type B (Conditional)** (20 problems) and **Type C (Consistency)** (99 problems) resolutions
  asserting consistency beyond ZFC should be paired with a formalized forcing notion establishing
  consistency (extending the repository's existing 29-chapter forcing library in
  `lean/Textbooks/Halbeisen`).

---

This directory and its contents were written by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
