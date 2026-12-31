---
name: 'Covering a homogeneous space by components meeting a dispersion set'
kind: general
concerns:
  properties: [homogeneous, has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.DispersionNetwork.cover
---
## Statement

Let $X$ be [homogeneous](../properties/homogeneous.md) with at least
one connected component containing two points. If $X\setminus D$ is
[totally disconnected](../properties/totally-disconnected.md), then
the components of the points of $D$ cover $X$.

## Proof

A homeomorphism takes components to components. By homogeneity every
point lies in a component with at least two points, and no such
component is contained in $X\setminus D$. $\blacksquare$
