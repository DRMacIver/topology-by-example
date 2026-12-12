---
name: Incidence space of an abelian group with an element of infinite order
family: incidence-spaces
hypothesis: [abelian, nontorsion]
hypothesis_phrase: '$G$ is abelian and has an element of infinite order'
order: 3
witness: {M: TopologyByExample.Spaces.Incidence.cyclic}
witness_proofs:
  abelian: TopologyByExample.Spaces.Incidence.cyclic_comm
  nontorsion: TopologyByExample.Spaces.Incidence.cyclic_order
example: 'the additive group of integers'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of an abelian group with an element of infinite order
---
## Definition

Take the [incidence topology](../../families/incidence-spaces/index.md) when $G$ is abelian and has an element of infinite order.

## Description

For the additive group of integers, begin the asymmetric construction
with $p=1$ and $q=3$. The shift by one generates the homeomorphism
group and has infinite order.
