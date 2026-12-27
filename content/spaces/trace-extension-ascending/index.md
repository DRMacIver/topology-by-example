---
name: 'Analytic line with ascending grades'
family: ranked-analytic-traces
hypothesis: [continuous, first-countable, hs, non-lindelof, noncompact]
order: 2
witness:
  X: 'TopologyByExample.RankedTrace.Graded TopologyByExample.RankedTrace.grading'
  r: '(TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.grading)'
witness_proofs:
  continuous: 'TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.grading'
  hs: 'TopologyByExample.RankedTrace.Graded.hs TopologyByExample.RankedTrace.grading'
  non-lindelof: 'TopologyByExample.RankedTrace.ascending_no_lindelof'
  noncompact: 'fun h ↦ TopologyByExample.RankedTrace.ascending_no_lindelof inferInstance'
example: 'analytic line with ascending grades'
construction: base
lean:
  module: TopologyByExample.Spaces.RankedTraceStudy
forms:
  subject: 'the analytic line with ascending grades'
---
## Definition

Choose a surjection of Cantor space onto $\omega_1$ and declare the
preimages of all initial segments open. Take the
[analytic extension](../../families/ranked-analytic-traces/index.md) for the identity from this
[graded trace](../../families/ranked-analytic-traces/results/grading.md) onto ordinary Cantor space.

## Description

[Least grades](../../families/ranked-analytic-traces/results/least.md) give
[hereditary separability](../../families/ranked-analytic-traces/values/hereditarily-separable.md).
The [initial segments](../../families/ranked-analytic-traces/results/ascending.md) witness
[failure of Lindelöfness](../../families/ranked-analytic-traces/values/not-lindelof.md), even though
the line is [countable dense homogeneous](../../families/ranked-analytic-traces/values/countable-dense-homogeneous.md).
