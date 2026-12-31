---
name: 'A countable union of closed $G_\delta$ spaces is a $G_\delta$ space'
kind: general
concerns:
  properties: [gdelta-space]
status: lean
lean: TopologyByExample.CantorUltrafilter.gdelta_space
---
## Statement

If a space is covered by countably many closed subspaces, each of
which is a [$G_\delta$ space](../properties/gdelta-space.md) in its
subspace topology, then it is itself a $G_\delta$ space.

## Proof

Each inclusion of a covering piece is a closed map. A closed subset
of the whole space has closed trace on every piece, hence $G_\delta$
trace there. Apply the [closed map test](gdelta-closed-map-cover.md). $\blacksquare$
