---
name: "Countable indiscrete product of a nonempty space is not anticompact"
kind: transfer
operator: indiscrete-countable-prod
clauses:
  - [arg1.empty-space-property, ~result.anticompact]
status: lean
lean: TopologyByExample.IndiscreteProd.not_anticompactSpace_clause
---
## Statement

If $X$ is nonempty, then $X \times I_{\aleph_0}$ is not [anticompact](../properties/anticompact.md).

## Proof

An infinite indiscrete fibre in $X \times I_{\aleph_0}$ is an infinite compact subset. $\blacksquare$
