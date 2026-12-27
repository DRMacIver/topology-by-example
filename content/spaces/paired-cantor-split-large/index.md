---
name: 'Split Cantor patches with many isolated points'
family: paired-cantor-patches
hypothesis: [split, slice, large-sample, many-isolated]
hypothesis_phrase: 'the slices are clopen and admit exact selections, there are $\mathfrak c$ isolated points and a separable subspace contains a discrete set of the same size'
order: 2
witness:
  D: TopologyByExample.TwinPatches.separated
witness_proofs:
  split: 'TopologyByExample.TwinPatches.split_label'
  slice: 'TopologyByExample.TwinPatches.split_selection'
  large-sample: 'TopologyByExample.TwinPatches.Forest.split_marked.large_full'
  many-isolated: 'TopologyByExample.TwinPatches.Forest.split_marked.many'
example: 'all points of the label-preserving construction'
example_name: 'the full split Cantor patch space'
construction: base
lean:
  module: TopologyByExample.Spaces.TwinPatchExamples
forms:
  subject: a split Cantor patch space with many isolated points
---
## Definition

Take [paired Cantor patches](../../families/paired-cantor-patches/index.md)
with clopen slices admitting exact selections. Require $\mathfrak c$
isolated points of the carrier and a separable subspace containing
a discrete set of the same size. Use, for example, the full
[label-preserving construction](../../families/paired-cantor-patches/results/recolour.md),
with its [reserved points](../../families/paired-cantor-patches/results/reserve.md)
and [marked sample closure](../../families/paired-cantor-patches/results/markers.md).

## Description

The example has [countable extent](../../families/paired-cantor-patches/values/slice-extent.md)
and a [separable metrizable compression](../../families/paired-cantor-patches/values/split-compression.md).
It fails the [countable chain condition](../../families/paired-cantor-patches/values/countable-chain-condition.md)
and is [not Lindelöf](../../families/paired-cantor-patches/values/lindelof.md).
