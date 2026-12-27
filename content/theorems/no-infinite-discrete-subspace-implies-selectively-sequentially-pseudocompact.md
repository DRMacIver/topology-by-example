---
name: 'Spaces without infinite discrete subspaces are selectively sequentially pseudocompact'
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: selectively-sequentially-pseudocompact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.selectivelySequentially
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [selectively sequentially pseudocompact](../properties/selectively-sequentially-pseudocompact.md).

## Proof

Take a [dense compact and sequentially compact subspace](no-infinite-discrete-subspace-dense-compact.md).
Given a sequence of nonempty open sets, choose a point from their
respective intersections with this subspace. The resulting sequence
has a convergent subsequence there and hence in the whole space. $\blacksquare$
