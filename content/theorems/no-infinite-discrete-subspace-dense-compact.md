---
name: 'Dense compact subspaces in the absence of infinite discrete subspaces'
kind: general
concerns:
  properties: [no-infinite-discrete-subspace, compact, sequentially-compact]
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.dense_compact
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
has a dense subspace that is both [compact](../properties/compact.md)
and [sequentially compact](../properties/sequentially-compact.md).

## Proof

Take a [T₁ subspace $A$ with dense saturation](t1-subspace-dense-saturation.md).
A discrete subspace of $A$ would also be discrete in $X$, so
$A$ is [Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md).
In particular $A$ is [compact](noetherian-implies-compact.md)
and [sequentially compact](noetherian-implies-sequentially-compact.md).

Let $K$ be the saturation of $A$. For any cover of $K$ by sets open
in $X$, take a finite subfamily covering $A$. Its union is an open
set containing $A$, so it contains $K$. Thus $K$ is compact.
The [saturation theorem](sequentially-compact-saturation.md) gives
sequential compactness. $\blacksquare$
