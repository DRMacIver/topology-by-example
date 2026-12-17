---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space is not anticompact"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.anticompact]
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.not_anticompactSpace_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is not [anticompact](../properties/anticompact.md).

## Proof

An infinite indiscrete fibre in $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is an infinite compact subset. $\blacksquare$
