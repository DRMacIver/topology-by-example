---
name: "Continuum single-point indiscrete blow-up of a nonempty space is uncountable"
kind: transfer
operator: single-point-continuum-blowup
clauses:
  - [arg1.empty-space-property, ~result.countable]
status: lean
lean: TopologyByExample.SinglePointContinuumBlowUp.not_countable_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{\mathfrak{c}}(X)$ is not [countable](../properties/countable.md).

## Proof

It contains an uncountable fibre of cardinality $\mathfrak{c}$. $\blacksquare$
