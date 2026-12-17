---
name: "Double-power-continuum indiscrete product of a nonempty space is not anticompact"
kind: transfer
operator: indiscrete-super-prod
clauses:
  - [arg1.empty-space-property, ~result.anticompact]
status: lean
lean: TopologyByExample.IndiscreteProd.not_anticompactSpace_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{2^{2^{\mathfrak{c}}}}$ is not [anticompact](../properties/anticompact.md).

## Proof

An infinite indiscrete fibre in $X \times I_{2^{2^{\mathfrak{c}}}}$ is an infinite compact subset. $\blacksquare$
