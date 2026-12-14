---
name: Nonempty products reflect cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: product
rule: iff-all
property: cardinality-at-most-2-to-c
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then the [product](../operators/product.md) $X \times Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if both $X$ and $Y$ do.

## Proof

Fixing a point in each factor gives injections of $X$ and $Y$ into $X \times Y$; the converse follows from $(2^{\mathfrak{c}}) \cdot (2^{\mathfrak{c}}) = 2^{\mathfrak{c}}$. $\blacksquare$
