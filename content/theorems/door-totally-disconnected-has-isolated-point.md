---
name: 'Isolated points in totally disconnected door spaces'
kind: implication
hypotheses: [door, totally-disconnected, ~discrete, ~almost-discrete]
conclusion: has-isolated-point
status: lean
lean: TopologyByExample.DoorSpace.hasIsolatedPoint
---
## Statement

Every [totally disconnected](../properties/totally-disconnected.md) [door space](../properties/door.md) with at least two nonisolated
points has an isolated point.

## Proof

If no point were isolated, the [ultrafilter description](door-ultrafilter-presentation.md)
would put every nonempty open set in the same ultrafilter. Hence any
two nonempty open sets would intersect. The space would be connected,
contrary to total disconnectedness and the existence of two distinct points. $\blacksquare$
