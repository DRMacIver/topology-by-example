# Open Problems in Pure Topology — Literature Survey & Formalized Frontier

This directory holds the bibliographic inventory, source coverage ledger, and ranked master
catalogue for the **4,874 formalized open problems in pure topology** under
`lean/TopologyByExample/OpenProblems/`.

## Key Files

* [`RANKED_OPEN_PROBLEMS.md`](RANKED_OPEN_PROBLEMS.md) — Human-readable ranked survey covering
  scope, logical classification (`Type A (ZFC)`, `Type B (Conditional)`, `Type C (Consistency)`),
  the complete 187-source reference coverage ledger, domain and module summaries, shared
  definitions in `Definitions.lean` and `DefinitionsExt.lean`, detailed Tier S flagship profiles,
  and the complete 4,874-row ranked index.
* [`catalogue.json`](catalogue.json) — Machine-readable ranked catalogue (`TBE-OP-0001` through
  `TBE-OP-4874`) in exact 1-to-1 bijection with the Lean 4 `Prop` declarations under
  `lean/TopologyByExample/OpenProblems/`, plus the full 187-source coverage ledger.
* [`acquired-books.json`](acquired-books.json) and
  [`tier3-acquired-references.json`](tier3-acquired-references.json) — Tracked bibliographic
  metadata (without local filenames) for the reference volumes and living serials acquired for
  this survey.

## Snapshot Statistics

* **Total formalized open problems**: **4,874** across **33 Lean modules**
* **Shared pure-topology definitions**: **195** (`Definitions.lean` + `DefinitionsExt.lean`)
* **Tiers**: Tier S = 94, Tier A = 857, Tier B = 3,554, Tier C = 369
* **Logical types**: Type A (ZFC) = 4,338, Type B (Conditional) = 133, Type C (Consistency) = 403
* **Directly cited reference sources**: **121** (out of 187 registered sources)

---

This document was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
