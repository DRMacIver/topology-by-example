---
name: "Local countable networks in products"
kind: transfer
operator: product
lean_universe: shared
rule: all-implies
property: locally-countable-network
status: lean
lean: TopologyByExample.LocallyCountableNetwork.prod
---
## Statement

If $X$ and $Y$ both [locally have a countable network](../properties/locally-countable-network.md),
then the [product](../operators/product.md) $X\times Y$ [locally has a countable network](../properties/locally-countable-network.md).

## Proof

Choose neighbourhoods with countable networks in the two factors.
Their product is a neighbourhood of the pair and has a
[countable network of rectangles](product-countable-network.md). $\blacksquare$
