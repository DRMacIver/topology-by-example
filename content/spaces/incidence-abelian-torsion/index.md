---
name: Incidence space of a non-Boolean abelian torsion group
family: incidence-spaces
hypothesis: [abelian, torsion, nonboolean]
hypothesis_phrase: '$G$ is an abelian torsion group with an element of order greater than two'
order: 2
witness: {M: TopologyByExample.Spaces.Incidence.ternary}
witness_proofs:
  abelian: TopologyByExample.Spaces.Incidence.ternary_comm
  torsion: TopologyByExample.Spaces.Incidence.ternary_torsion
  nonboolean: TopologyByExample.Spaces.Incidence.ternary_nonbool
example: 'the direct sum of countably many copies of $C_3$'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of a non-Boolean abelian torsion group
---
## Definition

Take the [incidence topology](../../families/incidence-spaces/index.md) when $G$ is an abelian torsion group with an element of order greater than two.

## Description

Take finitely supported ternary sequences with coordinatewise addition
modulo three. For the asymmetric construction use the first two unit
vectors as $p$ and $q$. Every nonzero element has order three, so a
nonidentity translation moves points in cycles of length three.
