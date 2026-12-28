---
name: 'Paths from the top of a mapping cylinder to its base'
kind: general
concerns: {properties: [path-connected, totally-disconnected, t2]}
status: lean
lean: TopologyByExample.IsMappingCylinder.interval_subset_range
---
## Statement

Let $X$ be a Hausdorff [mapping cylinder](cylinder-deformation.md)
with totally disconnected label space $K$.
Every path from $q(1,s)$ to the base contains $q([0,1]\times\{s\})$
in its image.

## Proof

The first coordinate descends to a continuous height on the quotient.
Let $u$ be the first time the path has height zero. Until $u$ the
path lies in the open product $(0,1]\times K$, so its label stays
constant by total disconnectedness. Every positive height occurs
there by the intermediate value theorem. The path image is compact
and hence closed, so it contains $q(0,s)$ as well. $\blacksquare$
