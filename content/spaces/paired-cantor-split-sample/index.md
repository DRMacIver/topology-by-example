---
name: 'Separable split Cantor patches'
family: paired-cantor-patches
hypothesis: [split, slice, large-sample, sampled]
hypothesis_phrase: 'the slices are clopen and admit exact selections, and a countable sample has closure containing a discrete set of size $\mathfrak c$'
order: 1
witness:
  D: TopologyByExample.TwinPatches.separatedSample
witness_proofs:
  split: 'TopologyByExample.TwinPatches.split_label'
  slice: 'TopologyByExample.TwinPatches.split_selection'
  large-sample: 'TopologyByExample.TwinPatches.Forest.split_marked.large_core'
  sampled: 'TopologyByExample.TwinPatches.Forest.split_marked.sampled'
example: 'the closure of the reserved sample in the label-preserving construction'
example_name: 'the split sample closure'
construction: base
lean:
  module: TopologyByExample.Spaces.TwinPatchExamples
forms:
  subject: a separable split Cantor patch space
---
## Definition

Take [paired Cantor patches](../../families/paired-cantor-patches/index.md)
with clopen slices admitting exact selections. Use as carrier the
closure of a countable set and require it to contain a discrete
subspace of cardinality $\mathfrak c$. One choice is the
[marked sample closure](../../families/paired-cantor-patches/results/markers.md)
in the [label-preserving construction](../../families/paired-cantor-patches/results/recolour.md).

## Description

This [separable](../../families/paired-cantor-patches/values/separable.md) space admits a
[separable metrizable compression](../../families/paired-cantor-patches/values/split-compression.md).
It is [ultranormal](../../families/paired-cantor-patches/values/split-ultranormal.md) and
[countably paracompact](../../families/paired-cantor-patches/values/split-paracompact.md).
The discrete set rules out [complete normality](../../families/paired-cantor-patches/values/completely-normal.md).
