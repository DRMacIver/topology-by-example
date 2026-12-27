---
name: Pointwise functions on a Prüfer surface with countably many centres
family: prufer-function-groups
hypothesis: [countable]
hypothesis_phrase: '$A$ is countable'
witness:
  A: 'Set.range ((↑) : ℚ → ℝ)'
witness_proofs:
  countable: TopologyByExample.PrueferFunction.rationals_countable
example: 'the set of rational centres'
example_name: 'the pointwise function group for rational centres'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.PrueferFunctionExamples
forms:
  subject: a pointwise function group for countably many centres
---
## Definition

In the [pointwise function group](../../families/prufer-function-groups/index.md)
$G_A$ take $A$ countable. For example, use all rational numbers
as centres.

## Description

The surface $P_A$ is [second countable](../../families/prufer-surfaces/values/second-countable.md).
The group has a [countable network](../../families/prufer-function-groups/values/network.md)
and [countable tightness](../../families/prufer-function-groups/values/tight.md),
yet [fails to be sequential](../../families/prufer-function-groups/values/not-sequential.md).
It has [no point-countable $\pi$-base](../../families/prufer-function-groups/results/pi-base.md)
since $|A|<\mathfrak c$.
