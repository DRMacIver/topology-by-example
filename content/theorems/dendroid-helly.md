---
name: Closed arc convex sets in a dendroid
kind: general
concerns:
  properties: [arc-connected, compact]
status: lean
lean: TopologyByExample.Dendroids.helly
---
## Statement

Every family of nonempty pairwise intersecting closed
[arc convex](dendroid-finite-helly.md) sets in a dendroid has
nonempty intersection.

## Proof

The [finite Helly property](dendroid-finite-helly.md) gives the
finite intersection property. Apply compactness. $\blacksquare$
