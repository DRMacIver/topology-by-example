---
name: 'Realisable $\gamma\mathbb N$-spaces with normal successors'
family: gamma-towers
hypothesis: [realisable, normal-successors]
requires: [uncountable-q-set]
hypothesis_phrase: 'the chain is realisable and the successor subspace is normal'
order: 3
witness:
  C: 'TopologyByExample.GammaTowers.stretched required_pos_uncountable_2d_q_2d_set'
witness_proofs:
  realisable: 'TopologyByExample.GammaTowers.stretched_realisable required_pos_uncountable_2d_q_2d_set'
  normal-successors: 'TopologyByExample.GammaTowers.stretched_normal required_pos_uncountable_2d_q_2d_set'
example: 'the initial Franklin–Rajagopalan chain stretched along branches from a $Q$-set'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a realisable $\gamma\mathbb N$-space with normal successors'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md) whose chain
is realised by a tower of least length. Require the successor
subspace to be normal. Given [an uncountable $Q$-set](../../axioms/uncountable-q-set.md)
one can [stretch the initial Franklin–Rajagopalan chain](../../theorems/gamma-tower-realisable-successors.md)
to obtain such a space.

## Description

These spaces are [ultranormal](../../families/gamma-towers/values/ultranormal.md).
They are [countably compact](../../families/gamma-towers/results/compact-realisation.md)
precisely when [$\mathfrak t=\aleph_1$](../../axioms/tower-number-aleph-one.md).
[Existence](../../theorems/gamma-tower-realisable-successors.md) already
requires an uncountable $Q$-set.
