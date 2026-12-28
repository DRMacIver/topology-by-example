---
name: 'Paired Cantor patches with many isolated points'
family: paired-cantor-patches
hypothesis: [rich, exact, large-sample, many-isolated]
hypothesis_phrase: 'the system is rich with exact selections, there are $\mathfrak c$ isolated points and a separable subspace contains a discrete set of that size'
order: 4
witness:
  D: TopologyByExample.TwinPatches.paired
witness_proofs:
  rich: 'TopologyByExample.TwinPatches.scheduled_rich'
  exact: 'TopologyByExample.TwinPatches.scheduled_exact'
  large-sample: 'TopologyByExample.TwinPatches.Forest.scheduled_marked.large_full'
  many-isolated: 'TopologyByExample.TwinPatches.Forest.scheduled_marked.many'
example: 'all points of the rich construction'
example_name: 'the full rich Cantor patch space'
construction: base
lean:
  module: TopologyByExample.Spaces.TwinPatchExamples
forms:
  subject: a rich paired Cantor patch space with many isolated points
---
## Definition

Take a rich system of [paired Cantor patches](../../families/paired-cantor-patches/index.md)
admitting exact selections. Require $\mathfrak c$ isolated points
of the carrier and a separable subspace containing a discrete
set of the same size. The full [scheduled system](../../families/paired-cantor-patches/results/schedule.md)
has [exact selections](../../families/paired-cantor-patches/results/doubling.md),
[reserved isolated points](../../families/paired-cantor-patches/results/reserve.md)
and a [sample closure of full size](../../families/paired-cantor-patches/results/markers.md).

## Description

The space is [locally compact](../../families/paired-cantor-patches/values/locally-compact.md),
[locally metrizable](../../families/paired-cantor-patches/values/locally-metrizable.md)
and [countably paracompact](../../families/paired-cantor-patches/values/rich-paracompact.md).
It has [countable extent](../../families/paired-cantor-patches/values/rich-extent.md)
but [uncountably many disjoint open sets](../../families/paired-cantor-patches/values/countable-chain-condition.md).
It [has no coarser metrizable topology](../../families/paired-cantor-patches/values/not-submetrizable.md).
