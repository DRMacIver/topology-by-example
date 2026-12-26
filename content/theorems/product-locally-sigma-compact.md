---
name: "Local σ-compactness in products"
kind: transfer
operator: product
lean_universe: shared
rule: all-implies
property: locally-sigma-compact
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.prod
---
## Statement

If $X$ and $Y$ are both [locally σ-compact](../properties/locally-sigma-compact.md),
then the [product](../operators/product.md) $X\times Y$ is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Choose σ-compact neighbourhoods of the two coordinates and write
each as a countable union of compact sets. The products of two such
compact sets are compact. There are countably many of these products,
and they cover the product neighbourhood. $\blacksquare$
