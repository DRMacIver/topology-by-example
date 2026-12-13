---
name: A closed extension has cardinality $\mathfrak{c}$ iff the original space does
kind: transfer
operator: closed-extension
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of a space $X$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) if and only if $X$ has cardinality $\mathfrak{c}$.

## Proof

The closed extension adjoins one point, so $|X^*| = |X| + 1$. Since $\mathfrak{c}$ is infinite, $|X| + 1 = \mathfrak{c}$ holds if and only if $|X| = \mathfrak{c}$. $\blacksquare$
