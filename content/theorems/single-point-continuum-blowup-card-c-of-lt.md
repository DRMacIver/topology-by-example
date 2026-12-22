---
name: "Continuum single-point indiscrete blow-up of a nonempty space of cardinality < c has cardinality c"
kind: transfer
operator: single-point-continuum-blowup
clauses:
  - [arg1.empty-space-property, ~arg1.cardinality-less-than-c, result.cardinality-c]
status: lean
lean: TopologyByExample.SinglePointContinuumBlowUp.card_eq_continuum_of_lt_clause
---
## Statement

If $X$ is nonempty and has [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md), then $\operatorname{BlowUp}_1^{\mathfrak{c}}(X)$ has [cardinality equal to $\mathfrak{c}$](../properties/cardinality-c.md).

## Proof

Cardinal arithmetic with an infinite factor of size $\mathfrak{c}$ absorbs any nonzero cardinal smaller than $\mathfrak{c}$. $\blacksquare$
