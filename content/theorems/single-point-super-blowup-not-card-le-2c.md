---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space has cardinality > 2^c"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.SinglePointSuperBlowUp.not_card_le_two_pow_continuum_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ does not have [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

Its cardinality is at least $2^{2^{\mathfrak{c}}} > 2^{\mathfrak{c}}$. $\blacksquare$
