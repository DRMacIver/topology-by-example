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

If $Y$ has cardinality $\mathfrak c$ and $X$ has cardinality smaller than $\mathfrak c$, then $X\sqcup Y$ has cardinality $\mathfrak c$.

## Proof

Write $\kappa$ for the smaller cardinality. Then $\mathfrak c+\kappa=\mathfrak c$. $\blacksquare$
