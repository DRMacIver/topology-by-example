---
name: Fortissimo space of cardinality $\aleph_2$
aliases: []
family: fortissimo-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 3
witness:
  X: TopologyByExample.FortissimoCardinalities.AlephTwo
witness_proofs:
  uncountable: TopologyByExample.FortissimoCardinalities.alephTwo_uncountable
example: 'the ordinals below $\omega_2$ with one point added'
example_name: 'the fortissimo space of cardinality $\aleph_2$'
cross_ids:
  pi-base: S000157
construction: base
lean:
  module: TopologyByExample.Spaces.FortissimoCardinalities
forms:
  subject: 'the fortissimo space of cardinality $\aleph_2$'
references:
- source: pi-base
  locator: S000157
---
## Definition

Take the ordinals below $\omega_2$ and adjoin a point $p$. Every ordinal is isolated, and an open set containing $p$ must have countable complement. This is the [fortissimo topology](../../families/fortissimo-spaces/index.md) on a set of cardinality $\aleph_2$.
