---
name: 'Compact coherence in the absence of infinite discrete subspaces'
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: k1-space
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.compactlyCoherent
---
## Statement

Any space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is a [$k_1$-space](../properties/k1-space.md).

## Proof

Each subspace still has no infinite discrete subspace, so
[has a dense compact subset](no-infinite-discrete-subspace-dense-compact.md).
The result follows by the
[criterion for compact coherence](compact-dense-subspaces-imply-k1.md). $\blacksquare$
