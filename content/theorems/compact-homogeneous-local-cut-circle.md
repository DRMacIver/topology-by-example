---
name: Recognising the circle by a local cut point
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_local_cut
concerns:
  properties: [homogeneous, locally-connected, compact]
  spaces: [circle]
---
## Statement

Every nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space with a
[local cut point](homogeneous-local-cut-charts.md) is homeomorphic
to the [circle](../spaces/circle/index.md).

## Proof

The space is second countable and completely metrizable, hence Baire.
It is [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md)
and has no isolated points by connectedness and nondegeneracy.
A local cut point therefore gives
[local real coordinates](homogeneous-local-cut-charts.md).
The [compact connected $1$-manifold classification](compact-connected-one-manifold-characterisation.md)
identifies the space with the circle. $\blacksquare$
