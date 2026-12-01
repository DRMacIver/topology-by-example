---
name: Fortissimo space of cardinality $\aleph_1$
aliases: []
family: fortissimo-spaces
hypothesis: [uncountable]
hypothesis_phrase: "$X$ is uncountable"
order: 2
witness:
  X: TopologyByExample.FortissimoCardinalities.AlephOne
witness_proofs:
  uncountable: TopologyByExample.FortissimoCardinalities.alephOne_uncountable
example: 'the ordinals below $\omega_1$ with one point added'
example_name: 'the fortissimo space of cardinality $\aleph_1$'
cross_ids:
  pi-base: S000155
construction: base
lean:
  module: TopologyByExample.Spaces.FortissimoCardinalities
forms:
  subject: 'the fortissimo space of cardinality $\aleph_1$'
references:
- source: pi-base
  locator: S000155
---
## Definition

Take the ordinals below $\omega_1$ and adjoin a point $p$. Every ordinal is isolated, and an open set containing $p$ must have countable complement. This is the [fortissimo topology](../../families/fortissimo-spaces/index.md) on a set of cardinality $\aleph_1$.
