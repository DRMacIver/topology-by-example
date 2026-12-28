---
name: 'Analytic line with a discrete trace'
family: ranked-analytic-traces
hypothesis: [continuous, discrete, nonseparable, non-lindelof, noncompact]
order: 5
witness:
  X: 'TopologyByExample.RankedTrace.Separated'
  r: 'TopologyByExample.RankedTrace.original'
witness_proofs:
  continuous: 'continuous_of_discreteTopology'
  nonseparable: 'TopologyByExample.RankedTrace.discrete_no_separable TopologyByExample.RankedTrace.original'
  non-lindelof: 'TopologyByExample.RankedTrace.discrete_no_lindelof TopologyByExample.RankedTrace.original'
  noncompact: 'TopologyByExample.RankedTrace.noncompact_of_no_separable (r := TopologyByExample.RankedTrace.original) continuous_of_discreteTopology (TopologyByExample.RankedTrace.discrete_no_separable TopologyByExample.RankedTrace.original)'
example: 'analytic line with a discrete trace'
construction: base
lean:
  module: TopologyByExample.Spaces.RankedTraceStudy
forms:
  subject: 'the analytic line with a discrete trace'
---
## Definition

Give the set of binary sequences the discrete topology. Take the
[analytic extension](../../families/ranked-analytic-traces/index.md) for the identity onto ordinary
Cantor space.

## Description

This line is [separable](../../families/ranked-analytic-traces/values/separable.md) and
[countable dense homogeneous](../../families/ranked-analytic-traces/values/countable-dense-homogeneous.md).
It contains a [closed discrete subspace of size continuum](../../families/ranked-analytic-traces/values/closed-discrete-continuum.md).
