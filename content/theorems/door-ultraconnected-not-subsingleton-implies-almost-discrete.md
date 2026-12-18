---
name: 'Ultraconnected door spaces with at least two points are almost discrete'
kind: implication
hypotheses: [door, ultraconnected, ~subsingleton]
conclusion: almost-discrete
status: lean
lean: TopologyByExample.DoorSpace.almostDiscrete_of_ultraconnected
cross_ids:
  pi-base: [T000576]
---
## Statement

Every ultraconnected door space with at least two points is almost discrete.

## Proof

Two distinct singletons cannot both be closed by ultraconnectedness.
Every nonisolated point has a closed singleton by the door property,
so at most one point is nonisolated. If all were isolated the space
would be discrete, with two disjoint closed singletons. $\blacksquare$
