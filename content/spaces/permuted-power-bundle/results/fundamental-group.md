---
name: The infinite perfect semidirect product
order: 2
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.deckGroup
---
## Statement

At every base point the fundamental group of $E$ is isomorphic to
$G=\Gamma^L\rtimes\Gamma$. This group is infinite and perfect.

## Proof

The [universal covering](covering.md) identifies the fundamental
group with $G$ by lifting loops, using inversion if the composition
conventions give the opposite group. The projection $(a,g)\mapsto g$
is onto the [infinite group](../../triangle-fibre-product-manifold/results/fundamental-group.md)
$\Gamma$. Since the acting copy of $\Gamma$ and all the coordinate
copies are perfect, the
[semidirect product is perfect](../../../theorems/permuted-power-perfect.md). $\blacksquare$
