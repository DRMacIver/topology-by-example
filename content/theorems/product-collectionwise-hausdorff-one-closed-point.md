---
name: Collectionwise Hausdorff products with a factor having at most one closed point
kind: transfer
operator: product
conditions: [arg2.at-most-one-closed-point]
clauses:
  - [~arg1.collectionwise-hausdorff, result.collectionwise-hausdorff]
status: lean
lean: TopologyByExample.collectionwiseHausdorffSpace_prod_of_unique_closedPoint
lean_proof: "fun _ ↦ TopologyByExample.collectionwiseHausdorffSpace_prod_of_unique_closedPoint c1"
---
## Statement

If $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and $Y$ has at most one closed point then $X\times Y$ is collectionwise
Hausdorff.

## Proof

Each point of a closed discrete set $D$ is closed in the product,
so its second coordinate is a closed point in $Y$. Thus if $D$ is
nonempty it lies in a single slice $X\times\{y\}$. It corresponds to
a closed discrete set in $X$. Pull back pairwise disjoint open
neighbourhoods of its points along the first projection. $\blacksquare$
