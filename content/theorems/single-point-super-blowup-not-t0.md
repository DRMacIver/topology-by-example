---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space is not T₀"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.t0]
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.not_t0Space_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is not [T₀](../properties/t0.md).

## Proof

Two distinct points in the same indiscrete fibre of $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ are topologically indistinguishable. $\blacksquare$
