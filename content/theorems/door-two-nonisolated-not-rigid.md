---
name: 'Two nonisolated points prevent rigidity in a door space'
kind: implication
hypotheses: [door, ~discrete, ~almost-discrete]
conclusion: ~rigid
status: lean
lean: TopologyByExample.DoorSpace.not_rigid
---
## Statement

A [door space](../properties/door.md) with at least two nonisolated points
fails to be [rigid](../properties/rigid.md).

## Proof

The singletons of any two nonisolated points are closed by the door
property. [Exchanging these two points](door-transpositions.md) gives
a nonidentity homeomorphism. $\blacksquare$
