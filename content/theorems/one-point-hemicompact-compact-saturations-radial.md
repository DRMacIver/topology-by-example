---
name: 'Radiality at infinity via hemicompactness and compact saturations'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.hemicompact, ~arg1.r0, ~arg1.coherent, ~arg1.well-filtered, ~arg1.k2-space, ~arg1.radial, result.radial]
status: lean
lean: TopologyByExample.OnePointTests.base_generated
lean_proof: >-
  fun h r c w k ↦ (@TopologyByExample.OnePointTests.base_generated X t h r c w k).radial
---
## Statement

Suppose $X$ is a [hemicompact](../properties/hemicompact.md)
[$k_2$-space](../properties/k2-space.md) that is
[$R_0$](../properties/r0.md), [coherent](../properties/coherent.md)
and [well-filtered](../properties/well-filtered.md).
If $X$ is [radial](../properties/radial.md), so is its
[one-point compactification](../operators/one-point-compactification.md).

## Proof

The saturation of any compact set is compact, since a finite collection
of open sets covering the original set also covers its saturation.
Here the saturation is [closed](r0-coherent-well-filtered-k2-weakly-locally-compact-implies-locally-relatively-compact.md),
so the original set has compact closure. The
[countable base test](one-point-countable-base-compact-closure.md)
now applies. $\blacksquare$
