---
name: Incidence space of a Boolean group
family: incidence-spaces
hypothesis: [boolean]
hypothesis_phrase: 'every element of $G$ is its own inverse'
order: 1
witness: {M: TopologyByExample.Spaces.Incidence.boolean}
witness_proofs:
  boolean: TopologyByExample.Spaces.Incidence.boolean_inv
example: 'the direct sum of countably many copies of $C_2$'
construction: base
lean:
  module: TopologyByExample.Spaces.IncidenceExamples
forms:
  subject: an incidence space of a Boolean group
---
## Definition

Take the [incidence topology](../../families/incidence-spaces/index.md) when every element of $G$ is its own inverse.

## Description

For example, use the finitely supported binary sequences with
coordinatewise addition modulo two. Apply the successive pair
construction to this group. Each translation interchanges any point
with its image.
