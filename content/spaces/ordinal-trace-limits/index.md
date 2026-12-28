---
name: 'Ordinal trace extensions with uncountable carrier and uncountable complement'
family: ordinal-trace-extensions
hypothesis: [large-carrier, misses, missing]
hypothesis_phrase: 'the carrier is uncountable, the patches miss an uncountable set and the traces fail to hit some infinite set'
order: 6
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.sparse TopologyByExample.OrdinalPatches.split
witness_proofs:
  large-carrier: 'TopologyByExample.OrdinalPatches.split_large'
  misses: 'TopologyByExample.OrdinalPatches.split_misses'
  missing: 'TopologyByExample.CompactTraces.OrdinalData.sparse_misses TopologyByExample.OrdinalPatches.split'
example: 'even traces over the patches with carrier the nonzero countable limit ordinals'
example_name: 'the even extension split at the limit ordinals'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: an ordinal trace extension with uncountable carrier and uncountable complement
---
## Definition

Take an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
with uncountable closed carrier. Require an uncountable set of
ordinals meeting each patch finitely and an infinite set of
integers meeting each trace finitely.
For example, [split at the limit ordinals](../ordinal-patch-limits/index.md)
and take [even traces](../../theorems/ordinal-trace-even.md).

## Description

An uncountable carrier
[precludes a $G_\delta$-diagonal](../../families/ordinal-patches/results/small-carrier.md)
on the [closed ordinal part](../../families/moore-trace-extensions/results/embedding.md)
and thus [on the whole space](../../families/ordinal-trace-extensions/results/diagonal.md).
The two finite intersection requirements rule out
[countable extent](../../families/ordinal-trace-extensions/results/extent.md)
and [pseudocompactness](../../families/ordinal-trace-extensions/results/pseudocompactness.md).
