---
name: Products of simply connected spaces are simply connected
kind: general
concerns:
  properties: [simply-connected]
status: lean
lean: TopologyByExample.LocalHomotopy.simplyConnected_pi
---
## Statement

Every product of [simply connected](../properties/simply-connected.md)
spaces is simply connected.

## Proof

The product is nonempty. Given two points, paths joining the
corresponding coordinates combine to give a path joining the points.
Similarly a loop contracts relative to its basepoint by contracting
each coordinate loop relative to its basepoint, since the product
topology makes the resulting homotopy continuous. $\blacksquare$
