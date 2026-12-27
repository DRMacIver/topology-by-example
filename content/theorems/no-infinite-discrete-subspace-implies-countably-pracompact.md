---
name: 'Spaces without infinite discrete subspaces are countably pracompact'
kind: implication
hypotheses: [no-infinite-discrete-subspace]
conclusion: countably-pracompact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.countablyPracompact
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [countably pracompact](../properties/countably-pracompact.md).

## Proof

Take a [dense compact and sequentially compact subspace](no-infinite-discrete-subspace-dense-compact.md).
This is enough by the
[dense compact subset criterion](dense-compact-implies-countably-pracompact.md). $\blacksquare$
