---
name: A point that is neither isolated nor closed
kind: general
concerns: {properties: [has-generic-point, has-focal-point, at-least-three-points]}
status: lean
lean: TopologyByExample.MarkedFibres.InfiniteBase.middle_of_three
---
## Statement

A space with a [generic point](../properties/has-generic-point.md),
a [focal point](../properties/has-focal-point.md) and
[at least three points](../properties/at-least-three-points.md)
has a point which is neither isolated nor closed.

## Proof

Choose a point distinct from the two given points. Its singleton
cannot be open, since every nonempty open set contains the generic
point. Nor can it be closed, since every nonempty closed set contains
the focal point. $\blacksquare$
