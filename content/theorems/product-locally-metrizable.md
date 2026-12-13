---
name: A product of two nonempty spaces is locally metrizable iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-metrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocallyMetrizableSpace.prod
status: lean
lean: TopologyByExample.LocallyMetrizableSpace.prod_iff
---
## Statement

A product of two [locally metrizable](../properties/locally-metrizable.md) spaces is locally metrizable.
If the product is locally metrizable and both factors are nonempty, then each factor
is locally metrizable.

## Proof

For $(x,y) \in X \times Y$, choose metrizable neighbourhoods $U$ of $x$ and $V$ of $y$.
Then $U \times V$ is a metrizable neighbourhood of $(x,y)$, since the sum of metrics on the factors induces their product topology.

Conversely, each factor embeds in the product by fixing a point of the other factor.
Intersecting a metrizable neighbourhood with a subspace through its centre gives
a metrizable neighbourhood in that subspace. $\blacksquare$
