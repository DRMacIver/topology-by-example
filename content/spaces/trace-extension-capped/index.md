---
name: 'Analytic line with capped grades'
family: ranked-analytic-traces
hypothesis: [continuous, first-countable, hs, lindelof, not-hl, noncompact]
order: 4
witness:
  X: 'TopologyByExample.RankedTrace.Graded TopologyByExample.RankedTrace.cap'
  r: '(TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.cap)'
witness_proofs:
  continuous: 'TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.cap'
  hs: 'TopologyByExample.RankedTrace.Graded.capped_hs'
  lindelof: 'TopologyByExample.RankedTrace.Graded.capped_cover'
  not-hl: 'TopologyByExample.RankedTrace.Graded.capped_no_hl'
  noncompact: 'TopologyByExample.RankedTrace.noncompact_of_no_hl (TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.cap) TopologyByExample.RankedTrace.Graded.capped_no_hl'
example: 'analytic line with capped grades'
construction: base
lean:
  module: TopologyByExample.Spaces.RankedTraceStudy
forms:
  subject: 'the analytic line with capped grades'
---
## Definition

Choose a [Bernstein colour](../../families/ranked-analytic-traces/results/cap.md) in the branches
of Cantor space. Give that colour grades mapping it onto $\omega_1$.
Give the other colour one further greatest grade. Take the
[analytic extension](../../families/ranked-analytic-traces/index.md) for the identity from the
[graded trace](../../families/ranked-analytic-traces/results/grading.md) onto ordinary Cantor space.

## Description

The [greatest grade](../../families/ranked-analytic-traces/results/capped.md) yields a
[hereditarily separable](../../families/ranked-analytic-traces/values/hereditarily-separable.md)
[Lindelöf space](../../families/ranked-analytic-traces/values/lindelof.md) that
[fails hereditary Lindelöfness](../../families/ranked-analytic-traces/values/not-hereditarily-lindelof.md).
