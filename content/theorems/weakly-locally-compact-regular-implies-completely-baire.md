---
name: Complete Baireness by local compactness
kind: implication
hypotheses: [regular, weakly-locally-compact]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_weaklyLocallyCompact
---
## Statement

Every [regular](../properties/regular.md) [weakly locally compact](../properties/weakly-locally-compact.md)
space is [completely Baire](../properties/completely-baire.md).

## Proof

A closed subspace is regular. Intersect a compact neighbourhood
of each point with the closed subspace to get a compact neighbourhood
in the subspace. Hence the subspace is
[Baire](regular-weakly-locally-compact-implies-baire.md). $\blacksquare$
