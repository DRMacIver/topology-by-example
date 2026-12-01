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

If $X$ has cardinality $\mathfrak c$ and $Y$ has cardinality smaller than $\mathfrak c$, then $X\sqcup Y$ has cardinality $\mathfrak c$.

## Proof

Write $\kappa$ for the smaller cardinality. Then $\mathfrak c+\kappa=\mathfrak c$. $\blacksquare$
