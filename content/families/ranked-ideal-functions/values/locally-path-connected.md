---
property: locally-path-connected
value: true
status: lean
lean: TopologyByExample.IdealPoint.Ranked.local_path
lean_proof: 'by have := h_path; have := h_local; exact TopologyByExample.IdealPoint.Ranked.local_path G'
when: [path, local]
---
Refine the finitely many restrictions of a cylinder by path connected
open sets in the target. Keep the paths at those coordinates in
the indicated sets while [reducing to finite support](../results/paths.md)
at all the others. The refined cylinder is path connected. $\blacksquare$
