---
name: Clopen singletons in spaces of countable extent with open components
kind: general
concerns: {properties: [open-components, countable-extent, has-isolated-point]}
status: lean
lean: TopologyByExample.DispersionComponents.extent_clopen_points
---
## Statement

A space with [open components](../properties/open-components.md) and
[countable extent](../properties/countable-extent.md) has at most
countably many clopen singletons.

## Proof

Let $S$ be the set of points whose singleton is clopen. Each such
singleton is a whole component, since a connected set meeting it
cannot meet its complement. Every point has its component as an open
neighbourhood, and this meets $S$ in at most the point itself.
Thus $S$ has no accumulation point, so it is countable. $\blacksquare$
