---
name: 'Rigid door spaces have at most three points'
kind: implication
hypotheses: [door, rigid]
conclusion: ~at-least-four-points
status: lean
lean: TopologyByExample.DoorSpace.cardinal_lt_four_of_rigid
---
## Statement

A [rigid](../properties/rigid.md) [door space](../properties/door.md) does not have [at least four points](../properties/at-least-four-points.md).

## Proof

In a door space each singleton is open and not closed, closed and not open, or both open and closed. If there were four
points, two of them would be of the same kind, and their
[transposition would be a homeomorphism](door-transpositions.md) other than the identity. $\blacksquare$
