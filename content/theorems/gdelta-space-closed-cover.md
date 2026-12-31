---
name: 'A countable closed cover by $G_\delta$ spaces'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.CantorUltrafilter.gdelta_space
---
## Statement

A space covered by countably many closed
[$G_\delta$ subspaces](../properties/gdelta-space.md)
is a $G_\delta$ space.

## Proof

Each inclusion of a covering piece is a closed map. A closed subset
of the whole space has closed trace on every piece, hence $G_\delta$
trace there. Apply the [closed map test](gdelta-closed-map-cover.md). $\blacksquare$
