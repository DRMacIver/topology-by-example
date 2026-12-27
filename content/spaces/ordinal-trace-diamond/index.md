---
name: 'Pseudocompact ordinal trace extensions of countable extent with a $G_\delta$-diagonal'
family: ordinal-trace-extensions
hypothesis: [labelled, catches, real-size, hitting]
requires: [diamond]
hypothesis_phrase: 'the ordinal part has size $\mathfrak c$, the patches admit independent labels and catch uncountable sets, and the traces are hitting'
order: 7
witness:
  M: TopologyByExample.CompactTraces.diamond required_pos_diamond
witness_proofs:
  labelled: 'TopologyByExample.CompactTraces.diamond_labelled required_pos_diamond'
  catches: 'TopologyByExample.CompactTraces.diamond_catches required_pos_diamond'
  real-size: '(TopologyByExample.CompactTraces.diamond required_pos_diamond).real_size required_pos_diamond.continuum_hypothesis'
  hitting: 'TopologyByExample.CompactTraces.diamond_hits required_pos_diamond'
example: 'hitting traces on the labelled ordinal patches constructed under diamond'
example_name: 'the hitting diamond extension'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a pseudocompact ordinal trace extension of countable extent with a $G_\delta$-diagonal
---
## Definition

Use an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
with hitting traces. Require the ordinal part to have size $\mathfrak c$,
admit a table of labels with independent neighbourhoods and have
patches catching every uncountable subset.
Under [diamond](../../axioms/diamond.md)
[there is such an extension](../../theorems/ordinal-trace-diamond-construction.md).

## Description

The space is [pseudocompact](../../families/ordinal-trace-extensions/results/pseudocompactness.md)
and [noncompact](../../families/ordinal-trace-extensions/values/compact.md),
with [countable extent](../../families/ordinal-trace-extensions/results/extent.md).
The diagonal is a [$G_\delta$](../../families/ordinal-trace-extensions/results/diagonal.md)
but cannot be a [regular $G_\delta$](../../families/ordinal-trace-extensions/results/regular-diagonal.md).
