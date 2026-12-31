---
name: 'Normal strongly Choquet subspaces are discrete'
order: 60
status: lean
lean: TopologyByExample.RigidTraces.normal_strong
---
## Statement

A subspace $A$ of $X$ is both [normal](../../../properties/normal.md)
and [strongly Choquet](../../../properties/strongly-choquet.md)
exactly when it is discrete.

## Proof

A strongly Choquet subspace is [$G_\delta$](choquet-subspaces.md) and
thus Borel. If also normal, it is [meagre in $X$](inner-category.md).
Its ordinary projection is meagre and the part missing from the
ordinary closure is meagre by the
[strong Choquet test](choquet-subspaces.md). This makes the entire
ordinary closure meagre. It has empty interior by the Baire theorem,
so $A$ is nowhere dense and hence discrete.

A discrete space is normal. Its points are singletons open in the
subspace, so the second player wins the strong Choquet game by
replying with the marked singleton. $\blacksquare$
