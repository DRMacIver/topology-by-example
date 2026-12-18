---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space has no countable dispersion set"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.SinglePointSuperBlowUp.not_hasCountableDispersionSet_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ does not [have a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Removing any countable set from an uncountable indiscrete fibre leaves at least two points, which form a non-singleton connected subset. $\blacksquare$
