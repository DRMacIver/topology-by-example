---
name: '$k_2$-Hausdorffness, coherence and well-filteredness at infinity over countably paracompact spaces'
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.countably-paracompact, ~arg1.submetacompact, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.countably-paracompact, ~arg1.submetacompact, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.submetacompact, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.countably-paracompact, ~arg1.meta-lindelof, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.countably-paracompact, ~arg1.meta-lindelof, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.meta-lindelof, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.countably-paracompact, ~arg1.van-douwen-d-space, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.countably-paracompact, ~arg1.van-douwen-d-space, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.van-douwen-d-space, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.countably-paracompact, ~arg1.sigma-discrete, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.countably-paracompact, ~arg1.sigma-discrete, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.sigma-discrete, ~arg1.well-filtered, result.well-filtered]
  - [~arg1.countably-paracompact, ~arg1.delta-set-space, ~arg1.k2-hausdorff, result.k2-hausdorff]
  - [~arg1.countably-paracompact, ~arg1.delta-set-space, ~arg1.coherent, result.coherent]
  - [~arg1.countably-paracompact, ~arg1.delta-set-space, ~arg1.well-filtered, result.well-filtered]
status: lean
lean: TopologyByExample.OnePointTests.countable
lean_proof: >-
  ⟨fun h s ↦ (@TopologyByExample.OnePointTests.submeta X t h s).two,
  fun h s ↦ (@TopologyByExample.OnePointTests.submeta X t h s).coherent,
  fun h s ↦ (@TopologyByExample.OnePointTests.submeta X t h s).filtered,
  fun h m ↦ (@TopologyByExample.OnePointTests.metaLindelof X t h m).two,
  fun h m ↦ (@TopologyByExample.OnePointTests.metaLindelof X t h m).coherent,
  fun h m ↦ (@TopologyByExample.OnePointTests.metaLindelof X t h m).filtered,
  fun h d ↦ (@TopologyByExample.OnePointTests.vanDouwen X t h d).two,
  fun h d ↦ (@TopologyByExample.OnePointTests.vanDouwen X t h d).coherent,
  fun h d ↦ (@TopologyByExample.OnePointTests.vanDouwen X t h d).filtered,
  fun h s ↦ (@TopologyByExample.OnePointTests.sigma X t h s).two,
  fun h s ↦ (@TopologyByExample.OnePointTests.sigma X t h s).coherent,
  fun h s ↦ (@TopologyByExample.OnePointTests.sigma X t h s).filtered,
  fun h d ↦ (@TopologyByExample.OnePointTests.delta X t h d).two,
  fun h d ↦ (@TopologyByExample.OnePointTests.delta X t h d).coherent,
  fun h d ↦ (@TopologyByExample.OnePointTests.delta X t h d).filtered⟩
---
## Statement

Let $X$ be [countably paracompact](../properties/countably-paracompact.md).
Assume it is [submetacompact](../properties/submetacompact.md),
[meta-Lindelöf](../properties/meta-lindelof.md),
[a D-space](../properties/van-douwen-d-space.md),
[$\sigma$-discrete](../properties/sigma-discrete.md) or
[a $\Delta$-space](../properties/delta-set-space.md).

Then [$k_2$-Hausdorffness](../properties/k2-hausdorff.md),
[coherence](../properties/coherent.md) and
[well-filteredness](../properties/well-filtered.md) each pass from $X$
to its [one-point compactification](../operators/one-point-compactification.md).

## Proof

The closure of each compact set is
[countably compact](countably-paracompact-compact-closure-countably-compact.md).
As a closed subspace it inherits the extra hypothesis. Thus it is compact
by [submetacompactness](countably-compact-submetacompact-implies-compact.md),
[meta-Lindelöfness](countably-compact-meta-lindelof-implies-compact.md),
[the D-space property](van-douwen-d-space-limit-point-compact-implies-compact.md),
[$\sigma$-discreteness](countably-compact-sigma-discrete-imply-compact.md)
or [the $\Delta$ property](countably-compact-delta-set-space-imply-compact.md).
Apply the [compact closure transfers](one-point-compact-closure-transfers.md).
$\blacksquare$
