---
name: 'Realisable $\gamma\mathbb N$-spaces with nonnormal successors'
family: gamma-towers
hypothesis: [realisable, bad-successors]
requires: [~bounding-number-aleph-one]
hypothesis_phrase: 'the chain is realisable and the successor subspace fails normality'
order: 4
witness:
  C: 'TopologyByExample.GammaTowers.boundedExample required_neg_bounding_2d_number_2d_aleph_2d_one'
witness_proofs:
  realisable: 'TopologyByExample.GammaTowers.bounded_realisable required_neg_bounding_2d_number_2d_aleph_2d_one'
  bad-successors: 'TopologyByExample.GammaTowers.bounded_nonnormal required_neg_bounding_2d_number_2d_aleph_2d_one'
example: 'the coloured construction using a common gap bound for the initial Franklin–Rajagopalan chain'
construction: base
lean:
  module: TopologyByExample.Spaces.GammaTowerWitnesses
forms:
  subject: 'a realisable $\gamma\mathbb N$-space with nonnormal successors'
---
## Definition

Use a [$\gamma\mathbb N$-space](../../families/gamma-towers/index.md) whose chain
is realised by a tower of least length. Require the successor
subspace to be nonnormal. If
[$\mathfrak b>\aleph_1$](../../axioms/bounding-number-aleph-one.md),
take a [common gap bound](../../families/gamma-towers/results/bounding.md) for the
[initial Franklin–Rajagopalan chain](../../theorems/gamma-tower-initial.md)
and use the [colouring construction](../../theorems/gamma-tower-gap-obstruction.md).

## Description

These spaces fail [complete normality](../../families/gamma-towers/results/separation.md)
by the [successor test](../../families/gamma-towers/results/successor-test.md).
They are [countably compact precisely when $\mathfrak t=\aleph_1$](../../families/gamma-towers/results/compact-realisation.md).
The [existence theorem](../../theorems/gamma-tower-realisable-obstruction.md)
also provides examples when every $Q$-set is countable.
