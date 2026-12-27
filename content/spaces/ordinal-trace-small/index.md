---
name: 'Nonpseudocompact ordinal trace extensions with countable carrier'
family: ordinal-trace-extensions
hypothesis: [small-carrier, misses, missing]
hypothesis_phrase: 'the closed carrier is countable, the patches miss an uncountable set and the traces fail to hit some infinite set'
order: 3
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.sparse TopologyByExample.OrdinalPatches.head
witness_proofs:
  small-carrier: 'TopologyByExample.OrdinalPatches.head_small'
  misses: 'TopologyByExample.OrdinalPatches.head_misses'
  missing: 'TopologyByExample.CompactTraces.OrdinalData.sparse_misses TopologyByExample.OrdinalPatches.head'
example: 'even traces over patches with a countably infinite closed initial segment as carrier'
example_name: 'the even extension with a countable initial segment'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a nonpseudocompact ordinal trace extension with countable carrier
---
## Definition

Use an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
with countable closed carrier. Require some uncountable set of
ordinals to meet every patch finitely and some infinite set
of integers to meet every trace finitely.
Take, for instance, [a countable initial segment as carrier](../ordinal-patch-initial/index.md)
and use [even traces](../../theorems/ordinal-trace-even.md).

## Description

This is a [Moore space](../../families/ordinal-trace-extensions/values/moore-space.md)
with a [$G_\delta$-diagonal](../../families/ordinal-trace-extensions/results/diagonal.md).
It fails both [pseudocompactness](../../families/ordinal-trace-extensions/results/pseudocompactness.md)
and [countable extent](../../families/ordinal-trace-extensions/results/extent.md).
