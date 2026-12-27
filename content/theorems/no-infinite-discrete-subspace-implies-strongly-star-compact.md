---
name: 'Finite discrete subspaces suffice for strong star-compactness'
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: strongly-star-compact
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.of_noInfiniteDiscreteSubspace
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [strongly star-compact](../properties/strongly-star-compact.md).

## Proof

Given an open cover, take [a set with full star](separated-star-selection.md)
meeting each cover member in at most one point. Each of its points
lies alone in the trace of some cover member on the set. Thus it is
a discrete subspace and hence finite. $\blacksquare$
