---
name: An open extension has cardinality at most $2^{\mathfrak{c}}$ iff the original space does
kind: transfer
operator: open-extension
rule: iff-all
property: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityAtMostTwoToContinuum_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of a space $X$ has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md) if and only if $X$ has cardinality at most $2^{\mathfrak{c}}$.

## Proof

The open extension adds a single point, so $|X| \le |X^*| = |X| + 1$. Since $2^{\mathfrak{c}}$ is infinite, $|X| + 1 \le 2^{\mathfrak{c}}$ holds if and only if $|X| \le 2^{\mathfrak{c}}$. $\blacksquare$
