---
property: metacompact
when: [captures-infinite]
value: false
status: lean
lean: TopologyByExample.TransversalFans.Data.CapturesInfinite.not_metacompact
lean_proof: 'by let := h_captures_infinite.1; exact TopologyByExample.TransversalFans.Data.CapturesInfinite.not_metacompact h_captures_infinite.2'
---
Every cutoff retains infinitely many tips at some node
by [capture](../results/infinite-capture.md). This rules out
[metacompactness](../results/finite-cuts.md). $\blacksquare$
