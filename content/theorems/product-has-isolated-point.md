---
name: A product has an isolated point iff both factors do
kind: transfer
operator: product
rule: iff-all
property: has-isolated-point
status: lean
lean: TopologyByExample.PolishSpaces.prod_hasIsolatedPoint_iff
---
## Statement

The [product](../operators/product.md) $X \times Y$ has an [isolated point](../properties/has-isolated-point.md) if and only if both $X$ and $Y$ have an isolated point.

## Proof

A singleton $\{(x, y)\}$ is open in the product topology if and only if both $\{x\}$ and $\{y\}$ are open in their respective factors. $\blacksquare$
