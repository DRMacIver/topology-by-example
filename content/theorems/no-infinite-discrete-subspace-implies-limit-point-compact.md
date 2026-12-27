---
name: "Accumulation points in the absence of infinite discrete subspaces"
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: limit-point-compact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.limitPointCompact
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [limit point compact](../properties/limit-point-compact.md).

## Proof

A set without an accumulation point is discrete. Each of its points
has a neighbourhood missing all the others. Such a set must be finite. $\blacksquare$
