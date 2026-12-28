---
name: 'Finite discrete subspaces in nodec spaces'
kind: implication
hypotheses: [no-infinite-discrete-subspace, nodec]
conclusion: noetherian
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.noetherian_of_nodec
---
## Statement

A [nodec space](../properties/nodec.md) with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [Noetherian](../properties/noetherian.md).

## Proof

Otherwise the [subsequence argument](no-infinite-discrete-subspace-t-half-imply-noetherian.md)
gives distinct points $a,b,c$ with $b\in\overline{\{a\}}$,
$c\in\overline{\{b\}}$ and $a\notin\overline{\{b\}}$.
Every open set meeting $\overline{\{b\}}$ contains $b$ and hence $a$,
so none lies inside the closure. Thus $\{b\}$ is nowhere
dense, yet its closure also contains $c$. $\blacksquare$
