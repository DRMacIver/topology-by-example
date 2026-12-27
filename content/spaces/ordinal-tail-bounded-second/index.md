---
name: 'Lindelöf ordinal tails of size ℵ₂'
family: ordinal-tail-groups
hypothesis: [second, short]
hypothesis_phrase: '$|I|=\aleph_2$ and $\operatorname{cf} I\le\aleph_0$'
witness:
  I: '(WithTop TopologyByExample.PLotsSpace.OmegaTwo)'
witness_proofs:
  second: 'TopologyByExample.OrdinalTail.second_top_size'
  short: 'TopologyByExample.OrdinalTail.short_top TopologyByExample.PLotsSpace.OmegaTwo'
example: '$I=\omega_2+1$'
example_name: 'the group $G(\omega_2+1)$'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'a Lindelöf ordinal-tail group of size $\aleph_2$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
with $|I|=\aleph_2$ and $\operatorname{cf} I\le\aleph_0$,
for example $I=\omega_2+1$.

## Description

The group is [Lindelöf](../../families/ordinal-tail-groups/values/lindelof.md)
and [ultraparacompact](../../families/ordinal-tail-groups/values/ultraparacompact.md),
but [fails complete normality](../../families/ordinal-tail-groups/values/not-complete.md).
