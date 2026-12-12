---
name: Anticompactness and products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
rule: iff-all
property: anticompact
forward_lean: TopologyByExample.Factors.Product.anti
status: lean
lean: TopologyByExample.Factors.Product.anti_iff
---
## Statement

Suppose $X$ and $Y$ are nonempty. The [product](../operators/product.md) $X\times Y$ is [anticompact](../properties/anticompact.md) if and only if both $X$ and $Y$ are anticompact. If both factors have the property, their product has it even when a factor is empty.

## Proof

Fix one coordinate to embed the other factor as a subspace. Compact sets in a factor remain compact in its copy, so anticompactness passes to the factors. Conversely a compact subset of the product has compact projections. If both factors are anticompact these projections are finite, and their product contains the original set. $\blacksquare$
