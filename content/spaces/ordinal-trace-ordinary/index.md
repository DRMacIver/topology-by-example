---
name: 'Nonpseudocompact extensions of the integers by $\omega_1$'
family: ordinal-trace-extensions
hypothesis: [ordinary, large-carrier, missing]
hypothesis_phrase: 'the ordinary ordinal topology comes from an uncountable carrier and the traces fail to hit some infinite set'
order: 1
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.sparse TopologyByExample.CompactTraces.usual
witness_proofs:
  ordinary: 'TopologyByExample.CompactTraces.usual_ordinary'
  large-carrier: '⟨_, TopologyByExample.CompactTraces.usual_carrier, Set.not_countable_univ⟩'
  missing: 'TopologyByExample.CompactTraces.OrdinalData.sparse_misses TopologyByExample.CompactTraces.usual'
example: 'even traces on the ordinary closed initial segments and their cuts'
example_name: 'the ordinary extension with even traces'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a nonpseudocompact extension of the integers by $\omega_1$
---
## Definition

Take an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
whose ordinal part has the usual order topology and an uncountable
closed carrier. Require some infinite set of integers to meet
each trace only finitely often. For instance take $K_\alpha=[0,\alpha]$
and [use only even integers](../../theorems/ordinal-trace-even.md)
in the traces.

## Description

The space is [normal](../../families/ordinal-trace-extensions/values/normal.md)
and [countably paracompact](../../families/ordinal-trace-extensions/values/countably-paracompact.md).
The omitted infinite set witnesses failure of
[pseudocompactness](../../families/ordinal-trace-extensions/results/pseudocompactness.md).
