---
name: 'Hereditarily realcompact ordinal spaces are countable'
kind: implication
hypotheses: [ordinal-space, hereditarily-realcompact]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_realcompact
cross_ids:
  pi-base: [T000810]
---
## Statement

Every [hereditarily realcompact](../properties/hereditarily-realcompact.md) [ordinal space](../properties/ordinal-space.md) is countable.

## Proof

An uncountable ordinal contains the space of countable ordinals
$[0,\omega_1)$. Each sequence in this subspace is bounded and lies in
a compact initial segment, so the subspace is countably compact. It is
not compact, since no finite family of bounded initial segments covers it.
But in a hereditarily realcompact space
[countably compact subspaces are compact](hereditarily-realcompact-countably-compact-subspaces.md). $\blacksquare$
