---
name: "Finiteness of discrete subspaces gives finite cellularity"
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: countably-many-regular-open-sets
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.regularOpens
---
## Statement

Every space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has [countably many regular open sets](../properties/countably-many-regular-open-sets.md).

## Proof

Choose a point from each member of a pairwise disjoint family of
nonempty open sets. Each chosen point is isolated among the chosen
points by its own open set. Hence the family is finite. Apply the
[finite regular open algebra criterion](finite-regular-open-algebra.md). $\blacksquare$
