---
name: 'Hereditarily paracompact ordinal spaces are countable'
kind: implication
hypotheses: [ordinal-space, hereditarily-paracompact]
conclusion: countable
status: lean
lean: TopologyByExample.OrdinalTopologySpace.countable_paracompact
cross_ids:
  pi-base: [T000807]
---
## Statement

Every [hereditarily paracompact](../properties/hereditarily-paracompact.md) [ordinal space](../properties/ordinal-space.md) is countable.

## Proof

An uncountable ordinal contains $[0,\omega_1)$, the space of countable
ordinals. Every sequence there lies in a compact initial segment, so the
space is countably compact. It is not compact, since the open bounded
initial segments cover it without a finite subcover. It cannot be
paracompact, since a locally finite family of nonempty open sets in a
countably compact space is finite. Indeed, points chosen from infinitely
many distinct members would have a cluster point violating local finiteness. $\blacksquare$
