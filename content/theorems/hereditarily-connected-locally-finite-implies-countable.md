---
name: Locally finite hereditarily connected spaces are countable
kind: implication
hypotheses: [hereditarily-connected, locally-finite]
conclusion: countable
status: lean
lean: TopologyByExample.HereditarilyConnectedSpace.countable_of_locallyFinite
cross_ids:
  pi-base: [T000567]
---
## Statement

Every [locally finite](../properties/locally-finite.md)
[hereditarily connected](../properties/hereditarily-connected.md) space
is [countable](../properties/countable.md).

## Proof

If the space is infinite, choose a countably infinite set of points
and a finite open neighbourhood of each. Any missed point would have
a finite open neighbourhood containing every chosen neighbourhood,
since the open sets form a chain. This is impossible, so the space
is a countable union of finite sets. $\blacksquare$
