---
name: Submetrizability and products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
rule: iff-all
property: submetrizable
forward_lean: TopologyByExample.Factors.Product.submetric
status: lean
lean: TopologyByExample.Factors.Product.submetric_iff
---
## Statement

Suppose $X$ and $Y$ are nonempty. The [product](../operators/product.md) $X\times Y$ is [submetrizable](../properties/submetrizable.md) if and only if both $X$ and $Y$ are submetrizable. If both factors have the property, their product has it even when a factor is empty.

## Proof

Fix one coordinate to embed the other factor as a subspace. A coarser metrizable topology restricts to a coarser metrizable topology on every subspace. Conversely the product of the two coarser metrizable topologies is metrizable and coarser than the original product topology. $\blacksquare$
