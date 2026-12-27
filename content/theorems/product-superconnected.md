---
name: "Superconnected products"
kind: transfer
operator: product
rule: iff-all
property: superconnected
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.SuperconnectedSpace.prod
status: lean
lean: TopologyByExample.SuperconnectedSpace.prod_iff
---
## Statement

For nonempty spaces $X,Y$, the [product](../operators/product.md)
$X\times Y$ is [superconnected](../properties/superconnected.md) if and only if both factors are.

## Proof

Use [preservation by products](products-superconnected.md). Conversely,
the projections are [continuous surjections](continuous-image-superconnected.md). $\blacksquare$
