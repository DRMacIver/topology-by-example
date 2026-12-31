---
name: The infinite perfect fundamental group
order: 5
status: lean
lean: TopologyByExample.TriangleGroups.Reflected.deckGroup
---
## Statement

At every point the fundamental group of $E$ is isomorphic
to $T=\Gamma^L\rtimes\Pi$. This group is infinite and perfect.

## Proof

Use the [universal covering](covering.md) and identify its
deck group with the fundamental group. Both
[$\Gamma$](../../triangle-fibre-product-manifold/results/fundamental-group.md)
and [$\Pi$](base.md) are perfect. Their copies generate $T$,
and the commutator subgroup of $T$ contains each copy since
it contains its commutators. The group $\Gamma$ is infinite. $\blacksquare$
