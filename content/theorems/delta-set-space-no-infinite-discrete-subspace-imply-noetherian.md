---
name: 'Finite discrete subspaces in $\Delta$-spaces'
kind: implication
hypotheses: [no-infinite-discrete-subspace, delta-set-space]
conclusion: noetherian
status: lean
lean: TopologyByExample.DeltaSetSpace.noetherian
---
## Statement

A [$\Delta$-space](../properties/delta-set-space.md) with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Otherwise the [subsequence argument](no-infinite-discrete-subspace-t-half-imply-noetherian.md)
gives infinitely many distinct points, each in the closure of the first
singleton. This contradicts the [finiteness of point closures](delta-set-space-finite-closures.md).
$\blacksquare$
