---
name: If a single-point indiscrete blow-up is biconnected, the space is
kind: transfer
operator: single-point-blowup
clauses:
  - [~result.biconnected, arg1.biconnected]
status: lean
lean: TopologyByExample.SinglePointBlowUp.biconnectedSpace_of
lean_proof: "fun _ ↦ TopologyByExample.SinglePointBlowUp.biconnectedSpace_of"
---
## Statement

If the [single-point indiscrete blow-up](../operators/single-point-blowup.md) $\operatorname{BlowUp}_1(X)$ is [biconnected](../properties/biconnected.md), then $X$ is biconnected.

## Proof

Any partition of $X$ into two disjoint connected sets pulls back under the inducing retraction to a partition of $\operatorname{BlowUp}_1(X)$ into two disjoint connected sets; one has at most one point, so its image in $X$ has at most one point. $\blacksquare$
