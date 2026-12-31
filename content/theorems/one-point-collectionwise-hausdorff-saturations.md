---
name: 'Coherence and well-filteredness at infinity over collectionwise Hausdorff spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.submetacompact, ~arg1.coherent, result.coherent]
  - [~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.submetacompact, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.meta-lindelof, ~arg1.coherent, result.coherent]
  - [~arg1.collectionwise-hausdorff, ~arg1.t0, ~arg1.countably-metacompact, ~arg1.meta-lindelof, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.coherent, result.coherent]
  - [~arg1.collectionwise-hausdorff, ~arg1.van-douwen-d-space, ~arg1.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.OnePointTests.closed_points
lean_proof: >-
  ⟨fun h t₀ s ↦ (@TopologyByExample.OnePointTests.closed_submeta X t h t₀ s).coherent,
  fun h t₀ s ↦ (@TopologyByExample.OnePointTests.closed_submeta X t h t₀ s).filtered,
  fun h t₀ c m ↦ (@TopologyByExample.OnePointTests.closed_meta X t h t₀ c m).coherent,
  fun h t₀ c m ↦ (@TopologyByExample.OnePointTests.closed_meta X t h t₀ c m).filtered,
  fun h d ↦ (@TopologyByExample.OnePointTests.closed_vanDouwen X t h d).coherent,
  fun h d ↦ (@TopologyByExample.OnePointTests.closed_vanDouwen X t h d).filtered⟩
---
## Statement

Suppose $X$ is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Each of [coherence](../properties/coherent.md) and
[well-filteredness](../properties/well-filtered.md) passes to its
[one-point compactification](../operators/one-point-compactification.md)
under any of the following conditions.

- $X$ is [$T_0$](../properties/t0.md) and
  [submetacompact](../properties/submetacompact.md).
- $X$ is $T_0$, [countably metacompact](../properties/countably-metacompact.md)
  and [meta-Lindelöf](../properties/meta-lindelof.md).
- $X$ is a [D-space](../properties/van-douwen-d-space.md).

## Proof

Use the [compact closure transfers](one-point-compact-closure-transfers.md).
The needed compact closures follow from the closed specialisation
arguments for the
[submetacompact](t0-submetacompact-cwh-weak-implies-locally-relatively-compact.md),
[meta-Lindelöf](t0-meta-lindelof-countably-metacompact-cwh-weak-implies-locally-relatively-compact.md)
and [D-space](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md)
cases. Those arguments establish compactness of the closure of any
compact subset before applying weak local compactness to obtain
compact neighbourhoods. $\blacksquare$
