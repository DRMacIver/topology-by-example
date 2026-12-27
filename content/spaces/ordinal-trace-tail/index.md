---
name: 'Pseudocompact extensions with a co-countable ordinal carrier'
family: ordinal-trace-extensions
hypothesis: [large-carrier, proper, catches, hitting, real-size]
requires: [ch]
hypothesis_phrase: 'the ordinal part of size $\mathfrak c$ is a proper refinement with uncountable carrier, the patches catch uncountable sets and the traces are hitting'
order: 5
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.full TopologyByExample.OrdinalPatches.tail required_pos_ch
witness_proofs:
  large-carrier: 'TopologyByExample.OrdinalPatches.tail_large'
  proper: 'TopologyByExample.OrdinalPatches.tail_refined'
  catches: 'TopologyByExample.OrdinalPatches.tail_catches'
  hitting: 'TopologyByExample.CompactTraces.OrdinalData.full_hits TopologyByExample.OrdinalPatches.tail required_pos_ch'
  real-size: 'TopologyByExample.OrdinalPatches.tail.cardinality.trans required_pos_ch.symm'
example: 'hitting traces with the ordinary ordinal tail as carrier and a countably infinite discrete initial segment'
example_name: 'the hitting extension over an ordinal tail'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a pseudocompact extension with a co-countable ordinal carrier
---
## Definition

Take an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
with hitting traces and an uncountable closed carrier. Require the
ordinal part to have size $\mathfrak c$ and a strictly finer topology
than the ordinary one, with patches catching all uncountable sets.
Equivalently, the [carrier complement](../../families/ordinal-patches/results/large-carrier.md)
must be countably infinite for these last two conditions.
Under [CH](../../axioms/ch.md) take an
[ordinal tail](../ordinal-patch-tail/index.md) and
[choose hitting traces](../../theorems/ordinal-trace-hitting.md).

## Description

The space is [pseudocompact](../../families/ordinal-trace-extensions/results/pseudocompactness.md)
with [countable extent](../../families/ordinal-trace-extensions/results/extent.md).
Its [failure of normality and countable paracompactness](../../families/ordinal-trace-extensions/results/hitting-tests.md)
follows from the strict refinement on the ordinal part.
