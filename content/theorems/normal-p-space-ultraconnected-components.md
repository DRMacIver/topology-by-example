---
name: Connected components of normal P-spaces are ultraconnected
kind: general
concerns:
  properties: [normal, p-space, ultraconnected]
status: lean
lean: TopologyByExample.PSpace.ultraconnected_connectedComponent
---
## Statement

In a [normal](../properties/normal.md) [P-space](../properties/p-space.md),
the connected component of every point is
[ultraconnected](../properties/ultraconnected.md).

## Proof

A connected component is closed, so it inherits normality.
It also inherits the P-space property, since a countable intersection of
relatively open sets is the trace of a countable intersection of open sets.
Being connected, it is [strongly connected](p-space-connected-strongly-connected.md)
and therefore [ultraconnected](normal-strongly-connected-implies-ultraconnected.md).
$\blacksquare$
