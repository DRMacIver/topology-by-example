---
name: Finite sums preserve continuum cardinality
kind: transfer
operator: sum
rule: all-implies
property: cardinality-c
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.sum
lean_proof: TopologyByExample.ExactCardinalityTransfers.sum h1 h2
---
## Statement

If $X$ and $Y$ each have [cardinality $\mathfrak{c}$](../properties/cardinality-c.md), then their disjoint sum $X \sqcup Y$ has cardinality $\mathfrak{c}$.

## Proof

Since $\mathfrak{c}$ is infinite, $|X \sqcup Y| = |X| + |Y| = \mathfrak{c} + \mathfrak{c} = \mathfrak{c}$. $\blacksquare$
