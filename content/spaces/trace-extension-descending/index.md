---
name: 'Analytic line with descending grades'
family: ranked-analytic-traces
hypothesis: [continuous, first-countable, hl, nonseparable, noncompact]
order: 3
witness:
  X: 'TopologyByExample.RankedTrace.Graded TopologyByExample.RankedTrace.reverseGrade'
  r: '(TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.reverseGrade)'
witness_proofs:
  continuous: 'TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.reverseGrade'
  hl: 'TopologyByExample.RankedTrace.Graded.hl TopologyByExample.RankedTrace.reverseGrade'
  nonseparable: 'TopologyByExample.RankedTrace.rev_no_separable'
  noncompact: 'TopologyByExample.RankedTrace.noncompact_of_no_separable (TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.reverseGrade) TopologyByExample.RankedTrace.rev_no_separable'
example: 'analytic line with descending grades'
construction: base
lean:
  module: TopologyByExample.Spaces.RankedTraceStudy
forms:
  subject: 'the analytic line with descending grades'
---
## Definition

Choose a surjection of Cantor space onto $\omega_1$ and declare the
preimages of all final segments open. Take the
[analytic extension](../../families/ranked-analytic-traces/index.md) for the identity from this
[reverse grading](../../families/ranked-analytic-traces/results/grading.md) onto ordinary Cantor space.

## Description

[Greatest grades](../../families/ranked-analytic-traces/results/greatest.md) give
[hereditary Lindelöfness](../../families/ranked-analytic-traces/values/hereditarily-lindelof.md).
The [nonseparable trace](../../families/ranked-analytic-traces/results/descending.md) rules out
[hereditary separability](../../families/ranked-analytic-traces/values/not-hereditarily-separable.md).
