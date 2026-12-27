---
name: 'Lindelöf ordinal tails of size ℵ₁'
family: ordinal-tail-groups
hypothesis: [first, short]
hypothesis_phrase: '$|I|=\aleph_1$ and $\operatorname{cf} I\le\aleph_0$'
witness:
  I: '(WithTop TopologyByExample.OmegaOne)'
witness_proofs:
  first: 'TopologyByExample.OrdinalTail.first_top_size'
  short: 'TopologyByExample.OrdinalTail.short_top TopologyByExample.OmegaOne'
example: '$I=\omega_1+1$'
example_name: 'the group $G(\omega_1+1)$'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'a Lindelöf ordinal-tail group of size $\aleph_1$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
with $|I|=\aleph_1$ and $\operatorname{cf} I\le\aleph_0$,
for example $I=\omega_1+1$.

## Description

The group is [Lindelöf](../../families/ordinal-tail-groups/values/lindelof.md)
and [monotonically normal](../../families/ordinal-tail-groups/values/monotone.md).
The second player has a [one-choice strategy](../../families/ordinal-tail-groups/results/games.md)
for ordinary covers but [no two-Markov Menger strategy](../../families/ordinal-tail-groups/values/two.md).
