---
name: Hyperconnectedness and separation after adding a countable cofinite layer
kind: transfer
operator: countable-cofinite-layer
clauses:
  - [result.hyperconnected]
  - [~result.t0, arg1.t0]
  - [~arg1.t0, result.t0]
  - [~result.t1, arg1.t1]
  - [~arg1.t1, result.t1]
status: lean
lean: TopologyByExample.CofiniteLayer.hyperconnected
lean_proof: >-
  ⟨TopologyByExample.CofiniteLayer.hyperconnected,
   TopologyByExample.CofiniteLayer.t0Space_iff.mp,
   TopologyByExample.CofiniteLayer.t0Space_iff.mpr,
   TopologyByExample.CofiniteLayer.t1Space_iff.mp,
   TopologyByExample.CofiniteLayer.t1Space_iff.mpr⟩
---
## Statement

The [countable cofinite layer extension](../operators/countable-cofinite-layer.md)
is [hyperconnected](../properties/hyperconnected.md). It preserves
and reflects [T₀](../properties/t0.md) and [T₁](../properties/t1.md).

## Proof

Any two nonempty open sets have cofinite trace on the infinite
added layer $D$ and hence meet. Each pair of points with at least
one member in $D$ can be distinguished in both directions. Indeed
$D$ is open and every singleton in $D$ is closed. For a pair in $X$,
the separations by open sets are exactly those available in $X$,
by the subspace topology. $\blacksquare$
