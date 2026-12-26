---
name: Open fibres of maps from P-spaces
kind: general
concerns: {properties: [p-space, gdelta-points]}
status: lean
lean: TopologyByExample.PSpace.locallyConstant
---
## Statement

Every continuous map from a [P-space](../properties/p-space.md)
to a space with [$G_\delta$ points](../properties/gdelta-points.md)
is locally constant.

## Proof

The inverse image of a singleton is a $G_\delta$ set, hence open.
Each point has its own fibre as a neighbourhood on which the map is constant. $\blacksquare$
