---
name: "Local separability in products"
kind: transfer
operator: product
lean_universe: shared
rule: all-implies
property: locally-separable
status: lean
lean: TopologyByExample.LocallySeparableSpace.prod
---
## Statement

If $X$ and $Y$ are both [locally separable](../properties/locally-separable.md),
then the [product](../operators/product.md) $X\times Y$ is [locally separable](../properties/locally-separable.md).

## Proof

Choose separable neighbourhoods of the two coordinates. In each
take a countable dense set. The product of the two sets is countable
and meets every nonempty relatively open rectangle in the product
neighbourhood. $\blacksquare$
