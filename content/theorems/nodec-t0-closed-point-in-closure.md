---
name: 'Singleton closures contain closed points in $T_0$ nodec spaces'
kind: general
concerns:
  properties: [nodec, t0, has-closed-point]
status: lean
lean: TopologyByExample.NodecSpace.exists_closed
---
## Statement

In a [$T_0$](../properties/t0.md) [nodec](../properties/nodec.md)
space, the closure of every singleton contains a
[closed point](../properties/has-closed-point.md).

## Proof

If the singleton is closed we are done. Otherwise its closure contains
a different point, which is [closed](nodec-t0-strict-specialisations.md). $\blacksquare$
