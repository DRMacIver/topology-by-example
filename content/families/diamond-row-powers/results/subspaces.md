---
name: 'Countability properties of subspaces'
order: 10
status: lean
lean: TopologyByExample.DiamondRows.Construction.subspaces
---
## Statement

For a subspace of $X_C^J$ the following conditions are equivalent.

* The subspace is first countable.
* The subspace is separable.
* The subspace has a countable base.

## Proof

In the first case the subspace is
[Lindelöf](../values/hereditarily-lindelof.md) and each projection
has [countable image](small-images.md). In the second case each
projection lies in the [countable closure](closures.md) of the
projection of a countable dense set, using the result for one factor.

Hence there are only countably many rows among all the projections,
as $J$ is countable. Their supports together occupy a countable set
$D$ of columns. Restriction to $J\times D$ embeds the subspace in
a countable product of two-point spaces, since extension by zero
is continuous. This gives a countable base. Such a base always
gives first countability and separability. $\blacksquare$
