---
name: 'Indiscrete spaces of size at least continuum are locally arc connected'
kind: implication
hypotheses: [indiscrete, ~cardinality-less-than-c]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.locallyArcConnectedSpace_of_large_indiscrete
cross_ids:
  pi-base: [T000451]
---
## Statement

Every [indiscrete](../properties/indiscrete.md) space of cardinality at least $\mathfrak{c}$ is [locally arc connected](../properties/locally-arc-connected.md).

## Proof

Given two distinct points, inject $[0,1]$ into the space and permute
the points of the space so that the endpoints map to the prescribed
points. The resulting injection is continuous by indiscreteness. Thus
the whole space is arc connected, and it is the only nonempty open set. $\blacksquare$
