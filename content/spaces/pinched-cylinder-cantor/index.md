---
name: Pinched cylinder over an uncountable totally separated compact metric space without isolated points
aliases: [pinched cylinder over the Cantor set]
family: pinched-cylinders
hypothesis: [zero-dimensional, countably-paracompact, no-isolated-points, dense, uncountable, totally-separated, compact, second-countable, perfectly-normal, not-locally-connected]
hypothesis_phrase: '$d$ has dense range in an uncountable, zero-dimensional, totally separated, compact, second countable, perfectly normal space $X$ without isolated points'
order: 3
witness: {X: '(ℕ → Bool)', d: 'TopologicalSpace.denseSeq (ℕ → Bool)'}
witness_proofs:
  no-isolated-points: 'TopologyByExample.CantorSet.instPerfectSpace'
  dense: 'TopologicalSpace.denseRange_denseSeq (ℕ → Bool)'
  uncountable: TopologyByExample.PinchedCylinder.uncountable_cantor
  not-locally-connected: TopologyByExample.PinchedCylinder.not_locallyConnectedSpace_cantor
example: 'the Cantor set with a dense sequence'
example_name: the pinched cylinder over the Cantor set
construction: base
lean:
  module: TopologyByExample.Spaces.PinchedCylinderExamples
forms:
  subject: a pinched cylinder over an uncountable totally separated compact metric space without isolated points
---
## Definition

Take the [pinched cylinder](../../families/pinched-cylinders/index.md) over an uncountable, zero-dimensional, totally separated, compact, second countable, perfectly normal space $X$ without isolated points and a dense sequence $d$. Such a space $X$ cannot be locally connected. Otherwise it would be [discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), and the countable range of $d$ would equal $X$.

Since $X$ is regular, Hausdorff and second countable, it is [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). For example, take the [Cantor set](../cantor-set/index.md) with any dense sequence. Each basic open neighbourhood fixes only finitely many binary coordinates, so contains more than one point.

The base is [paracompact](../../theorems/metrizable-implies-paracompact.md), hence [countably paracompact](../../theorems/paracompact-implies-countably-paracompact.md).

## Description

The space is [connected](../../families/pinched-cylinders/values/connected.md). Its [path components](../../families/pinched-cylinders/results/path-components.md) consist of the union of the marked lines and the individual unmarked lines. It is [second countable](../../families/pinched-cylinders/values/second-countable.md) and [weakly locally compact](../../families/pinched-cylinders/values/weakly-locally-compact.md). [No countable set](../../families/pinched-cylinders/values/no-countable-dispersion-set.md) meets every connected subset with more than one point.

The space has [no cut points](../../families/pinched-cylinders/values/no-cut-point.md). Only the marked path component is dense, so the space is [not homogeneous](../../families/pinched-cylinders/values/homogeneous.md).

The pinched cylinder has [covering dimension at most one](../../families/pinched-cylinders/values/dim-at-most-one.md).
