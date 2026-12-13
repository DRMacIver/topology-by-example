---
name: A one-point compactification has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
kind: transfer
operator: one-point-compactification
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_onePoint_iff
---
## Statement

The [one-point compactification](../operators/one-point-compactification.md) of a space $X$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has cardinality at most $2^{\mathfrak{c}}$.

## Proof

The one-point compactification adds a single point, so $|X| \le |X^*| = |X| + 1$. Since $2^{\mathfrak{c}}$ is infinite, $|X| + 1 \le 2^{\mathfrak{c}}$ holds if and only if $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
