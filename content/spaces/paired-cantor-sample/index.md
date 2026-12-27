---
name: 'Separable paired Cantor patches with exact selections'
family: paired-cantor-patches
hypothesis: [rich, exact, large-sample, sampled]
hypothesis_phrase: 'the system is rich with exact selections and the closure of a countable sample contains a discrete set of size $\mathfrak c$'
order: 3
witness:
  D: TopologyByExample.TwinPatches.pairedSample
witness_proofs:
  rich: 'TopologyByExample.TwinPatches.scheduled_rich'
  exact: 'TopologyByExample.TwinPatches.scheduled_exact'
  large-sample: 'TopologyByExample.TwinPatches.Forest.scheduled_marked.large_core'
  sampled: 'TopologyByExample.TwinPatches.Forest.scheduled_marked.sampled'
example: 'the closure of the reserved sample in the rich construction'
example_name: 'the paired sample closure'
construction: base
lean:
  module: TopologyByExample.Spaces.TwinPatchExamples
forms:
  subject: a separable paired Cantor patch space with exact selections
---
## Definition

Take a rich system of [paired Cantor patches](../../families/paired-cantor-patches/index.md)
admitting exact selections. The carrier is the closure of a
countable sample and must contain a discrete subspace of size
$\mathfrak c$. In the [scheduled construction](../../families/paired-cantor-patches/results/schedule.md),
use the [marked sample closure](../../families/paired-cantor-patches/results/markers.md).
The [doubling argument](../../families/paired-cantor-patches/results/doubling.md) gives the
required exact selections.

## Description

This [separable](../../families/paired-cantor-patches/values/separable.md),
[hereditarily realcompact](../../families/paired-cantor-patches/values/hereditarily-realcompact.md)
space is [countably paracompact](../../families/paired-cantor-patches/values/rich-paracompact.md)
and [ultranormal](../../families/paired-cantor-patches/values/exact-ultranormal.md).
Its [countable extent](../../families/paired-cantor-patches/values/rich-extent.md) and
[$G_\delta$ diagonal](../../families/paired-cantor-patches/values/gdelta-diagonal.md)
coexist with [failure of submetrizability](../../families/paired-cantor-patches/values/not-submetrizable.md).
The [obstruction to a regular diagonal](../../families/paired-cantor-patches/results/regular-diagonal.md)
distinguishes the ordinary diagonal condition here.
