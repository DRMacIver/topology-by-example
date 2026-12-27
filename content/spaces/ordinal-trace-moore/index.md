---
name: 'Pseudocompact ordinal trace extensions with countable carrier'
family: ordinal-trace-extensions
hypothesis: [small-carrier, misses, hitting, real-size]
requires: [ch]
hypothesis_phrase: 'the ordinal part has size $\mathfrak c$, the carrier is countable, the patches miss an uncountable set and the traces are hitting'
order: 4
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.full TopologyByExample.OrdinalPatches.head required_pos_ch
witness_proofs:
  small-carrier: 'TopologyByExample.OrdinalPatches.head_small'
  misses: 'TopologyByExample.OrdinalPatches.head_misses'
  hitting: 'TopologyByExample.CompactTraces.OrdinalData.full_hits TopologyByExample.OrdinalPatches.head required_pos_ch'
  real-size: 'TopologyByExample.OrdinalPatches.head.cardinality.trans required_pos_ch.symm'
example: 'hitting traces over patches with a countably infinite closed initial segment as carrier'
example_name: 'the hitting extension with a countable initial segment'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a pseudocompact ordinal trace extension with countable carrier
---
## Definition

Use an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
with a countable carrier and hitting traces. Require the ordinal part
to have size $\mathfrak c$ and contain an uncountable set meeting
every patch finitely. Under [CH](../../axioms/ch.md) take
[a countable initial segment as carrier](../ordinal-patch-initial/index.md)
and [choose hitting traces](../../theorems/ordinal-trace-hitting.md).

## Description

This is a [pseudocompact](../../families/ordinal-trace-extensions/results/pseudocompactness.md)
[Moore space](../../families/ordinal-trace-extensions/values/moore-space.md).
It contains a [closed discrete set of size $\mathfrak c$](../../families/ordinal-trace-extensions/values/closed-discrete-continuum.md)
and is [not submetrizable](../../families/ordinal-trace-extensions/values/submetrizable.md).
