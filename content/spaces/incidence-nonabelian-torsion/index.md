---
name: Incidence space of a nonabelian torsion group
family: incidence-spaces
hypothesis: [nonabelian, torsion]
hypothesis_phrase: '$G$ is a nonabelian torsion group'
order: 4
witness: {M: TopologyByExample.Spaces.Incidence.periodic}
witness_proofs:
  nonabelian: TopologyByExample.Spaces.Incidence.periodic_noncomm
  torsion: TopologyByExample.Spaces.Incidence.periodic_order
example: '$S_3\times\bigoplus_{\mathbb N} C_2$'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of a nonabelian torsion group
---
## Definition

Take the [incidence topology](../../families/incidence-spaces/index.md) when $G$ is a nonabelian torsion group.

## Description

Take the product of the symmetric group on three letters and the
direct sum of countably many copies of $C_2$. Conjugation leaves the
second component unchanged. Two distinct transpositions in the first
factor are noncommuting involutions. The twelfth power of every element
is the identity.
