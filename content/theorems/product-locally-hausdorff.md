---
name: A product of two nonempty spaces is locally Hausdorff iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-hausdorff
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocallyHausdorffSpace.prod
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.prod_iff
---
## Statement

A product of two [locally Hausdorff](../properties/locally-hausdorff.md) spaces is locally Hausdorff.
If the product is locally Hausdorff and both factors are nonempty, then each factor
is locally Hausdorff.

## Proof

For $(x,y) \in X \times Y$, choose Hausdorff neighbourhoods $U$ of $x$ and $V$ of $y$.
Then $U \times V$ is a Hausdorff neighbourhood of $(x,y)$, since a product of Hausdorff spaces is Hausdorff.

Conversely, each factor embeds in the product by fixing a point of the other factor.
Intersecting a Hausdorff neighbourhood with a subspace through its centre gives
a Hausdorff neighbourhood in that subspace. $\blacksquare$
