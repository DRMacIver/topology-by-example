---
name: Incidence space of a nonabelian group with an element of infinite order
family: incidence-spaces
hypothesis: [nonabelian, nontorsion]
hypothesis_phrase: '$G$ is nonabelian and has an element of infinite order'
order: 5
witness: {M: TopologyByExample.Spaces.Incidence.mixed}
witness_proofs:
  nonabelian: TopologyByExample.Spaces.Incidence.mixed_noncomm
  nontorsion: TopologyByExample.Spaces.Incidence.mixed_order
example: '$S_3\times\mathbb Z$'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of a nonabelian group with an element of infinite order
---
## Definition

Take the [incidence topology](../../families/incidence-spaces/index.md) when $G$ is nonabelian and has an element of infinite order.

## Description

Take the product of the symmetric group on three letters and the
additive group of integers. Conjugation leaves the integer component
unchanged. Two distinct transpositions in the first factor are
noncommuting involutions, while the second factor provides a
translation of infinite order.
