---
name: A product of two nonempty spaces is locally countable iff both factors are
kind: transfer
operator: product
rule: iff-all
property: locally-countable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.LocallyCountableSpace.prod
status: lean
lean: TopologyByExample.LocallyCountableSpace.prod_iff
---
## Statement

A product of two [locally countable](../properties/locally-countable.md) spaces is locally countable.
If the product is locally countable and both factors are nonempty, then each factor
is locally countable.

## Proof

For $(x,y) \in X \times Y$, choose countable neighbourhoods $U$ of $x$ and $V$ of $y$.
Then $U \times V$ is a countable neighbourhood of $(x,y)$, since a product of two countable sets is countable.

Conversely, each factor embeds in the product by fixing a point of the other factor.
Intersecting a countable neighbourhood with a subspace through its centre gives
a countable neighbourhood in that subspace. $\blacksquare$
