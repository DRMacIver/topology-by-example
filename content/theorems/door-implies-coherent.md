---
name: Door spaces are coherent
kind: implication
hypotheses: [door]
conclusion: coherent
status: lean
lean: TopologyByExample.DoorSpace.coherent
---
## Statement

Every [door space](../properties/door.md) is [coherent](../properties/coherent.md).

## Proof

The [intersection of any two compact sets](door-compact-intersection.md)
is compact, in particular when the sets are saturated. $\blacksquare$
