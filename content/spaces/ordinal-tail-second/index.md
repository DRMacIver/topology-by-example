---
name: 'Ordinal tails on the second uncountable ordinal'
family: ordinal-tail-groups
hypothesis: [second, long, slim]
hypothesis_phrase: '$|I|=\aleph_2$, $\operatorname{cf} I>\aleph_1$ and all proper initial segments have size at most $\aleph_1$'
witness:
  I: 'TopologyByExample.PLotsSpace.OmegaTwo'
witness_proofs:
  second: 'TopologyByExample.OrdinalTail.second_size'
  long: 'TopologyByExample.OrdinalTail.long_second'
  slim: 'TopologyByExample.OrdinalTail.slim_second'
example: '$I=\omega_2$'
example_name: 'the group $G(\omega_2)$'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.OrdinalTailResults
forms:
  subject: 'the ordinal-tail group on $\omega_2$'
---
## Definition

Take an [ordinal-tail group](../../families/ordinal-tail-groups/index.md)
with $|I|=\aleph_2$, $\operatorname{cf} I>\aleph_1$ and each proper
initial segment of size at most $\aleph_1$. This gives the order
$I=\omega_2$, since a longer order would already contain $\omega_2$
as a proper initial segment.

## Description

This [normal group](../../families/ordinal-tail-groups/values/normal.md)
is [real-factorizable but not weakly Lindelöf](../../theorems/ordinal-tail-factorisation.md).
It has [countable extent](../../families/ordinal-tail-groups/values/extent-long.md)
but [fails the D-property](../../families/ordinal-tail-groups/values/not-d.md).
