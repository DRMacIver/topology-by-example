---
name: A product of two nonempty spaces is locally finite iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-finite
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocallyFiniteSpace.prod
status: lean
lean: TopologyByExample.LocallyFiniteSpace.prod_iff
---
## Statement

A product of two [locally finite](../properties/locally-finite.md) spaces is locally finite.
If the product is locally finite and both factors are nonempty, then each factor
is locally finite.

## Proof

For $(x,y) \in X \times Y$, choose finite neighbourhoods $U$ of $x$ and $V$ of $y$.
Then $U \times V$ is a finite neighbourhood of $(x,y)$, since a product of two finite sets is finite.

Conversely, each factor embeds in the product by fixing a point of the other factor.
Intersecting a finite neighbourhood with a subspace through its centre gives
a finite neighbourhood in that subspace. $\blacksquare$
