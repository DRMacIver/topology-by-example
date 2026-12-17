---
name: "Power-continuum single-point indiscrete blow-up of a nonempty space does not have cardinality < c"
kind: transfer
operator: single-point-power-blowup
clauses:
  - [arg1.empty-space-property, ~result.cardinality-less-than-c]
status: lean
lean: TopologyByExample.SinglePointPowerBlowUp.not_card_lt_continuum_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{\mathfrak{c}}}(X)$ does not have [cardinality less than $\mathfrak{c}$](../properties/cardinality-less-than-c.md).

## Proof

Its cardinality is at least $2^{\mathfrak{c}} > \mathfrak{c}$. $\blacksquare$
