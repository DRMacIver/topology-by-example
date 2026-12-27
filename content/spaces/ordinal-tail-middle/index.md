---
name: 'Ordinal tails of size ℵ₂ and cofinality ℵ₁'
family: ordinal-tail-groups
hypothesis: [second, middle]
hypothesis_phrase: '$|I|=\aleph_2$ and $\operatorname{cf} I=\aleph_1$'
witness:
  I: '(TopologyByExample.PLotsSpace.OmegaTwo ⊕ₗ TopologyByExample.OmegaOne)'
witness_proofs:
  second: 'TopologyByExample.OrdinalTail.middle_size'
  middle: 'TopologyByExample.OrdinalTail.middle_sum'
example: '$I=\omega_2+\omega_1$'
example_name: 'the group $G(\omega_2+\omega_1)$'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'an ordinal-tail group of size $\aleph_2$ and cofinality $\aleph_1$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
with $|I|=\aleph_2$ and $\operatorname{cf} I=\aleph_1$,
for example $I=\omega_2+\omega_1$.

## Description

The group is [realcompact](../../families/ordinal-tail-groups/values/realcompact.md)
but [not real-factorizable](../../families/ordinal-tail-groups/results/factor.md).
Its [Lindelöf degree](../../families/ordinal-tail-groups/results/degree.md)
is $\aleph_1$, and its [density](../../families/ordinal-tail-groups/results/size.md)
is $\aleph_2$.
