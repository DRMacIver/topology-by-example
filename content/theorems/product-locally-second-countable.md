---
name: "Local second countability in products"
kind: transfer
operator: product
lean_universe: shared
rule: all-implies
property: locally-second-countable
status: lean
lean: TopologyByExample.LocallySecondCountableSpace.prod
---
## Statement

If $X$ and $Y$ are both [locally second countable](../properties/locally-second-countable.md),
then the [product](../operators/product.md) $X\times Y$ is [locally second countable](../properties/locally-second-countable.md).

## Proof

Choose second countable neighbourhoods of the two coordinates.
Their product is a neighbourhood of the pair. The rectangles from
their two countable bases give a countable base there. $\blacksquare$
