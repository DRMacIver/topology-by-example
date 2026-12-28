---
name: Paired maximal ladder systems on uncountably many nodes
family: ladder-systems
hypothesis: [maximal, paired]
order: 6
witness:
  I: TopologyByExample.LadderSystems.MaximalTips
  N: TopologyByExample.DowkerAlephTwo.Omega1 × Fin 2
  A: (TopologyByExample.LadderSystems.maximalFamily TopologyByExample.DowkerAlephTwo.Omega1).doubleNodes
witness_proofs:
  maximal: 'TopologyByExample.LadderSystems.Data.maximal_doubleNodes _ TopologyByExample.LadderSystems.uncountable_first (TopologyByExample.LadderSystems.maximal_chosen _)'
  paired: 'TopologyByExample.LadderSystems.Data.paired_doubleNodes _'
example: 'a maximal ladder system on $\omega_1$ with each node replaced by a pair'
example_name: a doubled maximal ladder system on the first uncountable ordinal
construction: base
lean:
  module: TopologyByExample.Spaces.LadderPaired
forms:
  subject: a paired maximal ladder system on uncountably many nodes
---
## Definition

Take a [maximal ladder system on uncountably many nodes](../ladder-system-maximal/index.md).
Require in addition a partition of the nodes into pairs such that
each ladder is a union of pairs.

For example, start with a maximal system on $\omega_1$ and replace
each node by two copies, inserting both copies in succession wherever
the original occurs. The ladders still have pairwise finite
intersections. Any infinite set of new nodes projects to an infinite
set of old ones, so maximality is preserved.

## Description

The space is [first countable](../../families/ladder-systems/values/first-countable.md),
[Hausdorff](../../families/ladder-systems/values/t2.md) and
[submaximal](../../families/ladder-systems/values/submaximal.md).
The pairing prevents it from having
[a small diagonal](../../families/ladder-systems/values/not-small-diagonal.md).
