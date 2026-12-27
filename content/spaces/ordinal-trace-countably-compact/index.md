---
name: 'Countably compact extensions of the integers by $\omega_1$'
family: ordinal-trace-extensions
hypothesis: [ordinary, large-carrier, hitting]
requires: [tower-number-aleph-one]
hypothesis_phrase: 'the ordinary ordinal topology comes from an uncountable carrier and the traces are hitting'
order: 2
witness:
  M: TopologyByExample.CompactTraces.reconstructed
witness_proofs:
  ordinary: 'TopologyByExample.CompactTraces.reconstructed_ordinary'
  large-carrier: 'TopologyByExample.CompactTraces.large_usual TopologyByExample.CompactTraces.reconstructed_usual'
  hitting: 'TopologyByExample.CompactTraces.reconstructed_hits required_pos_tower_2d_number_2d_aleph_2d_one'
example: 'the traces reconstructed from the initial Franklin–Rajagopalan space'
example_name: 'the Franklin–Rajagopalan extension'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a countably compact extension of the integers by $\omega_1$
---
## Definition

Take an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
whose ordinal part has the usual order topology and an uncountable
closed carrier. Require the traces to be hitting.
When [$\mathfrak t=\aleph_1$](../../axioms/tower-number-aleph-one.md),
the [initial Franklin–Rajagopalan space](../franklin-rajagopalan-initial/index.md)
[has such a presentation](../../theorems/ordinal-trace-initial.md).

## Description

These spaces are
[countably compact](../../families/ordinal-trace-extensions/results/countably-compact.md)
and [normal](../../families/ordinal-trace-extensions/values/normal.md).
The [tower number condition is necessary](../../theorems/ordinal-trace-countable-compactness.md)
even when one allows refinements of the ordinal topology.
