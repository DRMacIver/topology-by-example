---
name: A product is simply connected iff both factors are
kind: transfer
operator: product
rule: iff-all
property: simply-connected
status: lean
lean: TopologyByExample.CWComplexes.prod_simplyConnected_iff
---
## Statement

The [product](../operators/product.md) $X \times Y$ is [simply connected](../properties/simply-connected.md) if and only if both $X$ and $Y$ are simply connected.

## Proof

Paths and endpoint-preserving homotopies in $X \times Y$ correspond coordinatewise to pairs of paths and endpoint-preserving homotopies in $X$ and $Y$, and $X \times Y$ is nonempty if and only if both $X$ and $Y$ are nonempty. $\blacksquare$
