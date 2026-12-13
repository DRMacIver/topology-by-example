---
name: A closed extension has cardinality less than $\mathfrak{c}$ iff the original space does
kind: transfer
operator: closed-extension
rule: iff-all
property: cardinality-less-than-c
status: lean
lean: TopologyByExample.CoreCardinalityTransfers.cardinalityLessThanContinuum_closedExtension_iff
---
## Statement

The [closed extension](../operators/closed-extension.md) of a space $X$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) if and only if $X$ has cardinality less than $\mathfrak{c}$.

## Proof

The closed extension adjoins one point, so $|X| \le |X^*| = |X| + 1$. For any cardinal $\kappa < \mathfrak{c}$, we have $\kappa + 1 < \mathfrak{c}$, and conversely $|X| + 1 < \mathfrak{c}$ implies $|X| < \mathfrak{c}$. $\blacksquare$
