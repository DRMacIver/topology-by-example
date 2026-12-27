---
name: 'Spaces without infinite discrete subspaces are compact-bounded'
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: compact-bounded
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.compactBounded
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [compact-bounded](../properties/compact-bounded.md).

## Proof

Take a [dense compact and sequentially compact subspace](no-infinite-discrete-subspace-dense-compact.md).
It meets every nonempty open set, so it serves for any sequence of
such sets. $\blacksquare$
