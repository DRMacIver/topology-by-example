---
name: Connected cofinite-point extensions are strongly connected
kind: transfer
operator: cofinite-point
clauses:
  - [~result.connected, result.strongly-connected]
lean_proof: fun _ ↦ TopologyByExample.CofinitePoint.stronglyConnected
status: lean
lean: TopologyByExample.CofinitePoint.stronglyConnected
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [connected](../properties/connected.md), it is [strongly connected](../properties/strongly-connected.md).

## Proof

For a continuous real function $f$, choose a countable neighbourhood
base at its value at the new point. Each inverse image of a basic
neighbourhood misses only finitely many points. Outside the union of
these exceptional sets the function is constant. Its image is therefore
countable, and a countable connected subset of the line has at most one point. $\blacksquare$
