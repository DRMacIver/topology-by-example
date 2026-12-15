---
name: Locally connected linearly orderable spaces are locally compact
kind: implication
hypotheses: [locally-connected, linearly-orderable]
conclusion: locally-compact
status: lean
lean: TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.locallyCompactSpace_of_locallyConnectedSpace_orderTopology"
---
## Statement

Every [locally connected](../properties/locally-connected.md) [linearly orderable](../properties/linearly-orderable.md) space is [locally compact](../properties/locally-compact.md).

## Proof

Each point $x$ has a connected open neighbourhood $U$. A connected subset of a linearly ordered space is order convex, so the subspace topology on $U$ is the order topology of its induced order. Thus $U$ is a connected linearly ordered space, which is locally compact by [the connected case](connected-linearly-orderable-implies-locally-compact.md). A compact neighbourhood of $x$ in $U$ is a neighbourhood of $x$ in $X$, since $U$ is open. $\blacksquare$
