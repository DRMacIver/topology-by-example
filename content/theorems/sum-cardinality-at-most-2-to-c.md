---
name: Disjoint sums and cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: sum
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \oplus Y$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if both $X$ and $Y$ do.

## Proof

Since $X$ and $Y$ inject into $X \oplus Y$, the bound passes to both summands. Conversely, for $\kappa = 2^{\mathfrak{c}}$, $\kappa + \kappa = \kappa$. $\blacksquare$
