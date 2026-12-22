---
name: A closed point in one factor reflects collectionwise Hausdorffness to the other
kind: transfer
operator: product
clauses:
  - [~arg2.has-closed-point, ~result.collectionwise-hausdorff, arg1.collectionwise-hausdorff]
lean_proof: "fun _ _ ↦ TopologyByExample.ProductSeparation.collectionwise_reflect (Y := Y)"
exchange: true
status: lean
lean: TopologyByExample.ProductSeparation.collectionwise_reflect
---
## Statement

If $Y$ has a [closed point](../properties/has-closed-point.md) and
$X\times Y$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md),
then $X$ is collectionwise Hausdorff.

The same holds with the two factors exchanged.

## Proof

For a closed point $y$ of $Y$, the map $x\mapsto(x,y)$ embeds $X$
as a closed subspace of $X\times Y$. A closed discrete subset of
$X$ therefore has closed discrete image. Pull back pairwise disjoint
open neighbourhoods of the image points along this embedding.

Exchanging the two factors changes the product only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
