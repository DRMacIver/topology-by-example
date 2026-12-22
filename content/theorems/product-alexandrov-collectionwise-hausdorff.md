---
name: Collectionwise Hausdorffness of Alexandrov products
kind: transfer
operator: product
clauses:
  - [~arg1.alexandrov, ~arg2.alexandrov, ~arg1.collectionwise-hausdorff, ~arg2.collectionwise-hausdorff, result.collectionwise-hausdorff]
lean_proof: fun _ _ _ _ ↦ TopologyByExample.ProductSeparation.collectionwise_prod
status: lean
lean: TopologyByExample.ProductSeparation.collectionwise_prod
---
## Statement

The product of two [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Alexandrov spaces](../properties/alexandrov.md) is collectionwise Hausdorff.

## Proof

Each point of a closed discrete subset of $X\times Y$ is closed.
Taking horizontal and vertical sections of its singleton shows that
its two coordinates are closed points of the factors.

In either factor, distinct closed points have disjoint least open
neighbourhoods. Indeed, the two points form a closed discrete set,
so they have disjoint open neighbourhoods. In the product take the
product of the least open neighbourhoods of the two coordinates.
These neighbourhoods are pairwise disjoint, since distinct points
differ in some coordinate. $\blacksquare$
