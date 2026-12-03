---
name: A smaller summand preserves continuum cardinality in the sum (right)
kind: transfer
operator: sum
clauses:
  - [~arg1.cardinality-less-than-c, ~arg2.cardinality-c, result.cardinality-c]
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.sum_right_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.sum_right_less
---
## Statement

If $X$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md) and $Y$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md), then $X \sqcup Y$ has cardinality $\mathfrak{c}$.

## Proof

Since $|X| < \mathfrak{c}$ and $\mathfrak{c}$ is infinite, $|X \sqcup Y| = |X| + |Y| = |X| + \mathfrak{c} = \mathfrak{c}$. $\blacksquare$
