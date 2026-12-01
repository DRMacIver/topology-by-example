---
name: P-spaces and countable intersections of neighbourhoods
kind: general
status: lean
lean: TopologyByExample.pSpace_iff_countableInterFilter_nhds
concerns:
  properties:
  - p-space
---
## Statement

A space is a P-space if and only if every countable intersection of neighbourhoods of any one point is again a neighbourhood of that point.

## Proof

In a P-space, choose an open neighbourhood inside each given neighbourhood. Their intersection is open and contains the point. Conversely, if neighbourhood filters have this intersection property, a countable intersection of open sets is a neighbourhood of each of its points, hence is open. $\blacksquare$
