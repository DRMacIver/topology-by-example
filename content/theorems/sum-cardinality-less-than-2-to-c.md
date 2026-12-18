---
name: A disjoint sum has cardinality less than 2^c iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: cardinality-less-than-2-to-c
status: lean
lean: TopologyByExample.SumExtendedTransfers.cardinalityLessThanTwoPowContinuum_sum_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ has [cardinality less than $2^{\mathfrak{c}}$](../properties/cardinality-less-than-2-to-c.md) if and only if both $X$ and $Y$ do.

## Proof

Since $2^{\mathfrak{c}}$ is an infinite cardinal, $|X \sqcup Y| = |X| + |Y| < 2^{\mathfrak{c}}$ if and only if $|X| < 2^{\mathfrak{c}}$ and $|Y| < 2^{\mathfrak{c}}$. $\blacksquare$
