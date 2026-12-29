---
name: 'Products preserve countable $k$-networks'
kind: transfer
operator: product
rule: all-implies
property: countable-k-network
status: lean
lean: TopologyByExample.CountableKNetwork.product
---
## Statement

If both factors have a [countable $k$-network](../properties/countable-k-network.md),
so does their [product](../operators/product.md).

## Proof

The family of rectangles formed from the two $k$-networks is
countable. Thus every compact set meets only countably many of
them, so the [rectangle criterion](k-network-rectangles-countable-compact-intersections.md)
applies. $\blacksquare$
