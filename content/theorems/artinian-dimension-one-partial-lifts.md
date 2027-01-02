---
name: 'Partial lifts in Artinian spaces of dimension at most one'
kind: implication
hypotheses: [artinian, dim-at-most-one]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.of_free
lean_proof: >-
  TopologyByExample.LiftedGroups.of_free TopologyByExample.ArtinianSpace.free_fundamentalGroup
---
## Statement

In an [Artinian](../properties/artinian.md) space of
[dimension at most one](../properties/dim-at-most-one.md) the fundamental
groups admit [partial lifts](../properties/partial-lifts.md).

## Proof

Each [fundamental group is free](artinian-dimension-one-free-fundamental-groups.md).
Lifting its basis to the corresponding letters gives a homomorphic
section of the projection from the free group on its underlying set.
This section works for every finite set. $\blacksquare$
