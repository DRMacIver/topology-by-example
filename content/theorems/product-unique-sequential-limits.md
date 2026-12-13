---
name: Unique sequential limits in products
kind: transfer
operator: product
conditions:
- arg1.nonempty
- arg2.nonempty
rule: iff-all
property: unique-sequential-limits
forward_lean: TopologyByExample.Factors.Product.unique
status: lean
lean: TopologyByExample.Factors.Product.unique_iff
---
## Statement

Suppose $X$ and $Y$ are nonempty. The [product](../operators/product.md) $X\times Y$ has [unique sequential limits](../properties/unique-sequential-limits.md) if and only if both $X$ and $Y$ have unique sequential limits. If both factors have the property, their product has it even when a factor is empty.

## Proof

Fix one coordinate to embed the other factor as a subspace. Limits of sequences in a subspace remain limits in the ambient space, so uniqueness passes to the factors. Conversely any two limits in the product agree coordinate by coordinate, since the projections are continuous. $\blacksquare$
