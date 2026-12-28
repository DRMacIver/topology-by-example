---
name: 'Ordinal tails on doubled orders of cofinality ℵ₂'
family: ordinal-tail-groups
hypothesis: [second, long, double]
hypothesis_phrase: '$|I|=\aleph_2$, $\operatorname{cf} I>\aleph_1$ and $I$ is the sum of two isomorphic nonempty intervals'
witness:
  I: '(TopologyByExample.PLotsSpace.OmegaTwo ⊕ₗ TopologyByExample.PLotsSpace.OmegaTwo)'
witness_proofs:
  second: 'TopologyByExample.OrdinalTail.double_size'
  long: 'TopologyByExample.OrdinalTail.long_sum'
  double: 'TopologyByExample.OrdinalTail.double_sum TopologyByExample.PLotsSpace.OmegaTwo'
example: '$I=\omega_2+\omega_2$'
example_name: 'the group $G(\omega_2+\omega_2)$'
order: 6
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'an ordinal-tail group on a doubled order of size and cofinality $\aleph_2$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
on the ordinal sum of two isomorphic nonempty intervals, with
$|I|=\aleph_2$ and $\operatorname{cf} I>\aleph_1$.
For example, take $I=\omega_2+\omega_2$.

## Description

The group is [real-factorizable](../../families/ordinal-tail-groups/results/factor.md)
but [not normal](../../families/ordinal-tail-groups/results/double.md).
The first interval already has size $\aleph_2$, so
[tightness](../../families/ordinal-tail-groups/results/tightness.md)
is $\aleph_2$.
