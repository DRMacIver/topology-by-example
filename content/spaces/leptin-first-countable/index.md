---
name: 'Countably infinite powers of the Leptin group on $\omega_1$'
family: leptin-powers
hypothesis: [first, infinite]
hypothesis_phrase: '$I$ has size $\aleph_1$ and $J$ is countably infinite'
witness:
  I: TopologyByExample.OmegaOne
  J: ℕ
witness_proofs:
  first: TopologyByExample.Leptin.omega_size
example: '$I=\omega_1$ and $J=\mathbb N$'
example_name: 'the countable-row power on the countable ordinals'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.LeptinExamples
forms:
  subject: 'a countably infinite power of a Leptin group with $\aleph_1$ columns'
---
## Definition

Take a [Leptin power](../../families/leptin-powers/index.md)
$H_I^J$ with $\aleph_1$ columns and countably infinitely many
rows. For example, take $I=\omega_1$ and $J=\mathbb N$.

## Description

These powers have [cardinality $\mathfrak c$](../../families/leptin-powers/values/countable-size.md)
and [weight $\aleph_1$](../../families/leptin-powers/results/weight-cases.md).
They are [Lindelöf](../../families/leptin-powers/values/lindelof.md)
but [fail the Menger property](../../families/leptin-powers/values/infinite-menger.md).
