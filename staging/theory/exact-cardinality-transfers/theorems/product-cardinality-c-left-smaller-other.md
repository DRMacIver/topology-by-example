---
name: A smaller nonempty factor preserves continuum cardinality in the product (left)
kind: transfer
operator: product
clauses:
  - [~arg1.cardinality-c, ~arg2.cardinality-less-than-c, result.cardinality-c]
conditions: [arg2.nonempty]
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.prod_left_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.prod_left_less
---
## Statement

If $X$ has cardinality $\mathfrak c$ and $Y$ has cardinality smaller than $\mathfrak c$ and is nonempty, then $X\times Y$ has cardinality $\mathfrak c$.

## Proof

Write $\kappa$ for the smaller cardinality. Then $1\leq\kappa<\mathfrak c$ and $\mathfrak c\cdot\kappa=\mathfrak c$. $\blacksquare$
