---
name: A smaller summand preserves continuum cardinality in the sum (left)
kind: transfer
operator: sum
clauses:
  - [~arg1.cardinality-c, ~arg2.cardinality-less-than-c, result.cardinality-c]
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.sum_left_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.sum_left_less
---
## Statement

If $X$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) and $Y$ has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md), then $X \sqcup Y$ has cardinality $\mathfrak{c}$.

## Proof

Since $|Y| < \mathfrak{c}$ and $\mathfrak{c}$ is infinite, $|X \sqcup Y| = |X| + |Y| = \mathfrak{c} + |Y| = \mathfrak{c}$. $\blacksquare$
