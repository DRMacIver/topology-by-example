---
name: "Double-power-continuum single-point indiscrete blow-up of a nonempty space is not biconnected"
kind: transfer
operator: single-point-super-blowup
clauses:
  - [arg1.empty-space-property, ~result.biconnected]
status: lean
lean: TopologyByExample.SinglePointBlowUpBy.not_biconnectedSpace_clause
---
## Statement

If $X$ is nonempty, then $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is not [biconnected](../properties/biconnected.md).

## Proof

If $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ is connected, partitioning the infinite indiscrete fibre separates $\operatorname{BlowUp}_1^{2^{2^{\mathfrak{c}}}}(X)$ into two disjoint non-singleton connected subsets. $\blacksquare$
