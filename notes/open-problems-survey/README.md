# Open Problems in Pure Topology — Literature Survey & Formalized Frontier

This directory holds the bibliographic inventory, source coverage ledger, and ranked master
catalogue for the **4,908 formalized open problems in pure topology** under
`lean/TopologyByExample/OpenProblems/`.

## Key Files

* [`catalogue.json`](catalogue.json) — Live machine-readable ranked catalogue (`TBE-OP-0001`
  through `TBE-OP-4955`, 4,908 active entries after scrubbed solved landmarks) in exact 1-to-1
  bijection with the Lean 4 `Prop` declarations under `lean/TopologyByExample/OpenProblems/`,
  plus the full 187-source coverage ledger. Extended via `tools/expand_open_problems.py`.
* [`RANKED_OPEN_PROBLEMS.md`](RANKED_OPEN_PROBLEMS.md) — Human-readable snapshot of the initial
  4,874-problem literature survey covering scope, logical classification (`Type A (ZFC)`,
  `Type B (Conditional)`, `Type C (Consistency)`), the 187-source reference coverage ledger,
  domain and module summaries, shared definitions in `Definitions.lean` and `DefinitionsExt.lean`,
  and Tier S flagship profiles.
* [`acquired-books.json`](acquired-books.json) and
  [`tier3-acquired-references.json`](tier3-acquired-references.json) — Tracked bibliographic
  metadata (without local filenames) for the reference volumes and living serials acquired for
  this survey.

## Current Catalogue Statistics (`catalogue.json`)

* **Total formalized open problems**: **4,908** across **33 Lean modules**
* **Shared pure-topology definitions**: **195** (`Definitions.lean` + `DefinitionsExt.lean`)
* **Tiers**: Tier S = 94, Tier A = 863, Tier B = 3,592, Tier C = 359
* **Logical types**: Type A (ZFC) = 4,347, Type B (Conditional) = 133, Type C (Consistency) = 428
* **Directly cited reference sources**: **121** (out of 187 registered sources)

---

This document was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
