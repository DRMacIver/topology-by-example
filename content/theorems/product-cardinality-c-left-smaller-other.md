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

If $X$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md) and $Y$
is nonempty with
[cardinality smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md),
then $X \times Y$ has cardinality $\mathfrak{c}$.

## Proof

Write $\kappa = |Y|$. Because $Y$ is nonempty, we have $1 \le \kappa < \mathfrak{c}$,
so $|X \times Y| = \mathfrak{c} \cdot \kappa = \mathfrak{c}$. $\blacksquare$

Nonemptiness of $Y$ is necessary: if $Y$ is empty, then $X \times Y$ is empty.
