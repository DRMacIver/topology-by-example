---
name: Discrete spaces are extremally disconnected
kind: implication
hypotheses: [discrete]
conclusion: extremally-disconnected
status: lean
lean: TopologyByExample.DiscreteTopology.extremallyDisconnected
cross_ids:
  pi-base: [T000042, T000044, T000218, T000287, T000466, T000565]
---
## Statement

Every [discrete](../properties/discrete.md) space is
[extremally disconnected](../properties/extremally-disconnected.md): the closure of
every open set is open.

## Proof

In a discrete space every subset is open, in particular the closure of every open
set. $\blacksquare$
