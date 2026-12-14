---
name: Disjoint sums and cardinality less than $\mathfrak{c}$
kind: transfer
operator: sum
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.GapTransfers.cardinalityLessThanContinuum_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \oplus Y$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if both $X$ and $Y$ do.

## Proof

Each summand injects into $X \oplus Y$, and the sum of two cardinals strictly less than the infinite cardinal $\mathfrak{c}$ is strictly less than $\mathfrak{c}$. $\blacksquare$
