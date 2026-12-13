---
name: An open extension has cardinality less than $\mathfrak{c}$ iff the original space does
kind: transfer
operator: open-extension
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_openExtension_iff
---
## Statement

The [open extension](../operators/open-extension.md) of a space $X$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if $X$ has cardinality less than $\mathfrak{c}$.

## Proof

The open extension adds a single point, so $|X| \le |X^{\triangledown}| = |X| + 1$. For every cardinal $\kappa < \mathfrak{c}$, we have $\kappa + 1 < \mathfrak{c}$, and conversely $|X| + 1 < \mathfrak{c}$ implies $|X| < \mathfrak{c}$. $\blacksquare$
