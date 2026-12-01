---
name: A smaller nonempty factor preserves continuum cardinality in the product (right)
kind: transfer
operator: product
clauses:
  - [~arg1.cardinality-less-than-c, ~arg2.cardinality-c, result.cardinality-c]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.ExactCardinalityTransfers.prod_right_less
lean_proof: TopologyByExample.ExactCardinalityTransfers.prod_right_less
---
## Statement

If $Y$ has cardinality $\mathfrak c$ and $X$ has cardinality smaller than $\mathfrak c$ and is nonempty, then $X\times Y$ has cardinality $\mathfrak c$.

## Proof

Write $\kappa$ for the smaller cardinality. Then $1\leq\kappa<\mathfrak c$ and $\mathfrak c\cdot\kappa=\mathfrak c$. $\blacksquare$
