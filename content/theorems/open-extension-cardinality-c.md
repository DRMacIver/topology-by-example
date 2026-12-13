---
name: An open extension has cardinality $\mathfrak{c}$ iff the original space does
kind: transfer
operator: open-extension
rule: iff-all
property: cardinality-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityContinuum_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of a space $X$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) if and only if $X$ has cardinality $\mathfrak{c}$.

## Proof

The open extension adds a single point, so $|X^{\triangledown}| = |X| + 1$. Since $\mathfrak{c}$ is infinite, $|X| + 1 = \mathfrak{c}$ holds if and only if $|X| = \mathfrak{c}$. $\blacksquare$
