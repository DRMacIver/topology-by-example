---
name: Ladder systems with disjoint tails on $\aleph_1$ nodes and tips
family: ladder-systems
hypothesis: [aleph-one, separated]
order: 1
witness:
  I: TopologyByExample.DowkerAlephTwo.Omega1
  N: TopologyByExample.DowkerAlephTwo.Omega1 × ℕ
  A: TopologyByExample.LadderSystems.rows TopologyByExample.DowkerAlephTwo.Omega1
witness_proofs:
  aleph-one: TopologyByExample.LadderSystems.rows_size
  separated: TopologyByExample.LadderSystems.rows_separated _
example: 'the ladders $s_i(n)=(i,n)$ for $i<\omega_1$'
example_name: the disjoint rows
construction: base
lean:
  module: TopologyByExample.Spaces.LadderSystemExamples
forms:
  subject: a ladder system with disjoint tails on $\aleph_1$ nodes and tips
---
## Definition

Use a [ladder system](../../families/ladder-systems/index.md) with
$\aleph_1$ tips and $\aleph_1$ nodes such that pairwise disjoint
tails can be chosen. For example take $I=\omega_1$ and
$N=\omega_1\times\mathbb N$, with $s_i(n)=(i,n)$.

## Description

Such spaces are [metrizable](../../families/ladder-systems/values/metrizable.md).
They have a [compact open basis](../../families/ladder-systems/values/compact-open-basis.md)
and [uncountable extent](../../families/ladder-systems/values/uncountable-extent.md).
