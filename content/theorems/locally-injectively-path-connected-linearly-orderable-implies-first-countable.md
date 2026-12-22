---
name: Locally injectively path connected linearly orderable spaces are first countable
kind: implication
hypotheses: [locally-injectively-path-connected, linearly-orderable]
conclusion: first-countable
status: lean
lean: TopologyByExample.firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology
lean_proof: "by obtain ⟨o, h⟩ := h2; have : OrderTopology X := h; exact TopologyByExample.firstCountableTopology_of_locallyInjectivelyPathConnected_orderTopology"
---
## Statement

Every [locally injectively path connected](../properties/locally-injectively-path-connected.md) [linearly orderable](../properties/linearly-orderable.md) space is [first countable](../properties/first-countable.md).

## Proof

Each point has a neighbourhood base of injectively path connected open sets. Such a set is connected, hence order convex, so it is a path connected linearly ordered space in its subspace topology and is first countable by [the path connected case](path-connected-linearly-orderable-implies-first-countable.md). A neighbourhood base at the point inside this open set is a neighbourhood base in $X$. $\blacksquare$
