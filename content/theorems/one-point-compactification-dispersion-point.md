---
name: A connected one-point compactification of a totally disconnected space has a dispersion point
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.connected, ~arg1.totally-disconnected, result.has-dispersion-point]
status: lean
lean: TopologyByExample.hasDispersionPoint_onePoint
lean_proof: "fun _ _ ↦ TopologyByExample.hasDispersionPoint_onePoint"
---
## Statement

If $X$ is [totally disconnected](../properties/totally-disconnected.md) and its [one-point compactification](../operators/one-point-compactification.md) $X^*$ is [connected](../properties/connected.md), then $X^*$ has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

Removing the point at infinity from $X^*$ leaves a subspace homeomorphic to $X$, which is totally disconnected. Since $X^*$ is connected, the point at infinity is a dispersion point of $X^*$. $\blacksquare$
