---
name: Binary products of completely quasi-metrizable spaces
kind: transfer
operator: product
rule: iff-all
property: completely-quasi-metrizable
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CompletelyQuasiMetrizableSpace.prod
status: lean
lean: TopologyByExample.CompletelyQuasiMetrizableSpace.prod_iff
---
## Statement

If both factors are [completely quasi-metrizable](../properties/completely-quasi-metrizable.md), then so is their [product](../operators/product.md). The converse holds when both factors are nonempty.

## Proof

With the [maximum distance](product-quasi-metrizable.md), forward Cauchy sequences and symmetric convergence are coordinatewise. For reflection the factors are quasi-metrizable. Each singleton in a factor is the intersection of its closure and all forward balls about it of radii $1/(n+1)$, by two-sided separation. Fixing that coordinate thus embeds the other factor as [a closed set intersected with a $G_\delta$ set](completely-quasi-metrizable-subspaces.md). $\blacksquare$
