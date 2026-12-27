---
name: 'Analytic line with a singly isolated trace'
family: ranked-analytic-traces
hypothesis: [continuous, first-countable, hs, hl, noncompact]
order: 1
witness:
  X: 'TopologyByExample.RankedTrace.Graded TopologyByExample.RankedTrace.binary'
  r: '(TopologyByExample.RankedTrace.Graded.forget TopologyByExample.RankedTrace.binary)'
witness_proofs:
  continuous: 'TopologyByExample.RankedTrace.Graded.continuous TopologyByExample.RankedTrace.binary'
  hs: 'TopologyByExample.RankedTrace.Graded.binary_hs'
  hl: 'TopologyByExample.RankedTrace.Graded.binary_hl'
  noncompact: 'TopologyByExample.RankedTrace.Graded.binary_not_compact'
example: 'analytic line with a singly isolated trace'
construction: base
lean:
  module: TopologyByExample.Spaces.RankedTraceStudy
forms:
  subject: 'the analytic line with a singly isolated trace'
---
## Definition

In Cantor space give the constantly zero branch grade $0$ and all
other branches grade $1$. Give the branches the [graded topology](../../families/ranked-analytic-traces/results/grading.md),
so just the zero branch becomes isolated. Take the
[analytic extension](../../families/ranked-analytic-traces/index.md) for the identity from this trace onto
Cantor space.

## Description

The [two grades](../../families/ranked-analytic-traces/results/binary.md) give both
[hereditary separability](../../families/ranked-analytic-traces/values/hereditarily-separable.md) and
[hereditary Lindelöfness](../../families/ranked-analytic-traces/values/hereditarily-lindelof.md).
The line is [connected](../../families/ranked-analytic-traces/values/connected.md) and
[totally path disconnected](../../families/ranked-analytic-traces/values/totally-path-disconnected.md).
