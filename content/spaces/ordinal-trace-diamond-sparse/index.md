---
name: 'Nonpseudocompact ordinal trace extensions of countable extent with a $G_\delta$-diagonal'
family: ordinal-trace-extensions
hypothesis: [labelled, catches, real-size, missing]
requires: [diamond]
hypothesis_phrase: 'the ordinal part has size $\mathfrak c$, the patches admit independent labels and catch uncountable sets, and some infinite set of integers meets each trace finitely'
order: 8
witness:
  M: TopologyByExample.CompactTraces.OrdinalData.sparse (TopologyByExample.OrdinalPatches.chosen required_pos_diamond)
witness_proofs:
  labelled: 'TopologyByExample.CompactTraces.diamond_labelled required_pos_diamond'
  catches: 'TopologyByExample.CompactTraces.diamond_catches required_pos_diamond'
  real-size: '(TopologyByExample.CompactTraces.diamond required_pos_diamond).real_size required_pos_diamond.continuum_hypothesis'
  missing: 'TopologyByExample.CompactTraces.OrdinalData.sparse_misses (TopologyByExample.OrdinalPatches.chosen required_pos_diamond)'
example: 'even traces on the labelled ordinal patches constructed under diamond'
example_name: 'the even diamond extension'
construction: base
lean:
  module: TopologyByExample.Spaces.CompactTraceExamples
forms:
  subject: a nonpseudocompact ordinal trace extension of countable extent with a $G_\delta$-diagonal
---
## Definition

Use an [ordinal trace extension](../../families/ordinal-trace-extensions/index.md)
where the traces fail to hit some infinite set. Require the ordinal
part to have size $\mathfrak c$, admit a table of labels with independent
neighbourhoods and have patches catching all uncountable sets.
Under [diamond](../../axioms/diamond.md) choose
[labelled patches](../ordinal-patch-diamond/index.md)
and [even traces](../../theorems/ordinal-trace-even.md).

## Description

The choice of traces leaves both
[countable extent](../../families/ordinal-trace-extensions/results/extent.md)
and the [$G_\delta$-diagonal](../../families/ordinal-trace-extensions/results/diagonal.md)
unchanged. It prevents [pseudocompactness](../../families/ordinal-trace-extensions/results/pseudocompactness.md).
