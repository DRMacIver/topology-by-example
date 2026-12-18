---
name: 'Connected T₁ door spaces'
kind: general
concerns: {properties: [door, t1, connected, discrete]}
status: lean
lean: TopologyByExample.DoorSpace.connectedFree
---
## Statement

In every nondiscrete connected [$T_1$](../properties/t1.md) [door space](../properties/door.md), the nonempty open sets
form a free ultrafilter.

## Proof

There is no isolated point, since its singleton would be clopen and the
space would be a singleton. The [ultrafilter description](door-ultrafilter-presentation.md)
therefore identifies the nonempty open sets with an ultrafilter.
No singleton belongs to the ultrafilter, so it is free. $\blacksquare$
