---
name: If a one-point compactification is totally disconnected, so is the space
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.totally-disconnected, arg1.totally-disconnected]
status: lean
lean: TopologyByExample.totallyDisconnectedSpace_of_onePoint
lean_proof: "fun _ ↦ TopologyByExample.totallyDisconnectedSpace_of_onePoint"
---
## Statement

If $X^*$ is [totally disconnected](../properties/totally-disconnected.md), then so
is $X$.

## Proof

The space $X$ is a subspace of $X^*$, so a connected subset of $X$ is a connected
subset of $X^*$, and it has at most one point. $\blacksquare$
