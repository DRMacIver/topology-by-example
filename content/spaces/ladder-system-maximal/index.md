---
name: Maximal ladder systems on uncountably many nodes
family: ladder-systems
hypothesis: [maximal]
order: 5
witness:
  I: TopologyByExample.LadderSystems.MaximalTips
  N: TopologyByExample.DowkerAlephTwo.Omega1
  A: TopologyByExample.LadderSystems.maximalFamily TopologyByExample.DowkerAlephTwo.Omega1
witness_proofs:
  maximal: '⟨TopologyByExample.LadderSystems.uncountable_first, TopologyByExample.LadderSystems.maximal_chosen _⟩'
example: 'a maximal family of injective sequences with pairwise almost disjoint ranges in $\omega_1$'
example_name: a maximal ladder space on the first uncountable ordinal
construction: base
lean:
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a maximal ladder system on uncountably many nodes
---
## Definition

Use a [ladder system](../../families/ladder-systems/index.md)
on an uncountable set $N$ of nodes. Require every infinite
subset of $N$ to meet some ladder infinitely often.
For example take $N=\omega_1$ and a
[maximal family](../../theorems/ladder-system-maximal-family.md) of
injective sequences with pairwise almost disjoint ranges.

## Description

These spaces are [locally compact](../../families/ladder-systems/values/locally-compact.md)
and [pseudocompact](../../families/ladder-systems/values/pseudocompact.md).
They have [uncountably many tips](../../families/ladder-systems/results/many-tips.md)
and are [not compact](../../families/ladder-systems/values/not-compact.md).
They are neither [pseudonormal](../../families/ladder-systems/values/not-pseudonormal.md)
nor [developable](../../families/ladder-systems/values/not-developable.md).
