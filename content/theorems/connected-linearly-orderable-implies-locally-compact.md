---
name: Connected linearly orderable spaces are locally compact
kind: implication
hypotheses: [connected, linearly-orderable]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_preconnectedSpace_orderTopology"
---
## Statement

Every [connected](../properties/connected.md) [linearly orderable](../properties/linearly-orderable.md) space is [locally compact](../properties/locally-compact.md).

## Proof

A connected linearly ordered space is densely ordered and every nonempty subset that is bounded above has a least upper bound. It follows that every closed interval $[a,b]$ is compact. A point that is neither least nor greatest has the neighbourhood $[a,b]$ with $a < x < b$, and a least or greatest point has a neighbourhood of the form $[x,b]$ or $[a,x]$. So every point has a compact neighbourhood. $\blacksquare$
