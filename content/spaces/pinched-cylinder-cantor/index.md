---
name: Pinched cylinder over an uncountable totally separated compact metric space
aliases: [pinched cylinder over the Cantor set]
family: pinched-cylinders
hypothesis: [dense, uncountable, totally-separated, compact, second-countable, perfectly-normal, not-locally-connected]
hypothesis_phrase: '$d$ has dense range in an uncountable, totally separated, compact, second countable, perfectly normal space $X$ that is not locally connected'
order: 3
witness: {X: '(ℕ → Bool)', d: 'TopologicalSpace.denseSeq (ℕ → Bool)'}
witness_proofs:
  dense: 'TopologicalSpace.denseRange_denseSeq (ℕ → Bool)'
  uncountable: TopologyByExample.PinchedCylinder.uncountable_cantor
  not-locally-connected: TopologyByExample.PinchedCylinder.not_locallyConnectedSpace_cantor
example: 'the Cantor set with a dense sequence'
example_name: the pinched cylinder over the Cantor set
construction: base
lean:
  module: TopologyByExample.Spaces.PinchedCylinderExamples
forms:
  subject: a pinched cylinder over an uncountable totally separated compact metric space
---
## Definition

Take the [pinched cylinder](../../families/pinched-cylinders/index.md) over an uncountable, totally separated, compact, second countable, perfectly normal space $X$ and a dense sequence $d$. Such a space $X$ cannot be locally connected. Otherwise it would be [discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md), and the countable range of $d$ would equal $X$.

Since $X$ is regular, Hausdorff and second countable, it is [metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). For example, take the [Cantor set](../cantor-set/index.md) with any dense sequence.

## Description

The space is [connected](../../families/pinched-cylinders/values/connected.md). Its [path components](../../families/pinched-cylinders/results/path-components.md) consist of the union of the marked lines and the individual unmarked lines. It is [second countable](../../families/pinched-cylinders/values/second-countable.md) and [weakly locally compact](../../families/pinched-cylinders/values/weakly-locally-compact.md). [No countable set](../../families/pinched-cylinders/values/no-countable-dispersion-set.md) meets every connected subset with more than one point.
