---
name: Nonempty products reflect cardinality less than $\mathfrak{c}$
kind: transfer
operator: product
rule: iff-all
property: cardinality-less-than-c
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.GapTransfers.cardinalityLessThanContinuum_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if both $X$ and $Y$ do.

## Proof

Fixing a point in each factor gives injections of $X$ and $Y$ into $X \times Y$, and the product of two cardinals strictly less than the infinite cardinal $\mathfrak{c}$ is strictly less than $\mathfrak{c}$. $\blacksquare$
