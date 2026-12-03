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

If $X$ is nonempty with
[cardinality smaller than $\mathfrak{c}$](../properties/cardinality-less-than-c.md)
and $Y$ has [cardinality $\mathfrak{c}$](../properties/cardinality-c.md), then
$X \times Y$ has cardinality $\mathfrak{c}$.

## Proof

Write $\kappa = |X|$. Because $X$ is nonempty, we have $1 \le \kappa < \mathfrak{c}$,
so $|X \times Y| = \kappa \cdot \mathfrak{c} = \mathfrak{c}$. $\blacksquare$

Nonemptiness of $X$ is necessary: if $X$ is empty, then $X \times Y$ is empty.
