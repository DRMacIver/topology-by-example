---
name: 'Ordinal tails of size and cofinality ℵ₁'
family: ordinal-tail-groups
hypothesis: [first, middle]
hypothesis_phrase: '$|I|=\operatorname{cf}I=\aleph_1$'
witness:
  I: 'TopologyByExample.OmegaOne'
witness_proofs:
  first: 'TopologyByExample.RankedP.omega_card'
  middle: 'TopologyByExample.OrdinalTail.middle_first'
example: '$I=\omega_1$'
example_name: 'the group $G(\omega_1)$'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'an ordinal-tail group of size and cofinality $\aleph_1$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
with $|I|=\operatorname{cf} I=\aleph_1$, for example $I=\omega_1$.

## Description

The group is [monotonically normal](../../families/ordinal-tail-groups/values/monotone.md)
and a [D-space](../../families/ordinal-tail-groups/values/d.md).
It is [not real-factorizable](../../families/ordinal-tail-groups/results/factor.md)
and has [uncountable extent](../../families/ordinal-tail-groups/values/no-extent.md).
