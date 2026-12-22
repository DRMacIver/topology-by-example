---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space is uncountable"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.countable]
status: lean
lean: TopologyByExample.SinglePointSuperBlowUp.not_countable_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is not [countable](../properties/countable.md).

## Proof

It contains a fibre of cardinality $2^{2^{\mathfrak{c}}}$. $\blacksquare$
