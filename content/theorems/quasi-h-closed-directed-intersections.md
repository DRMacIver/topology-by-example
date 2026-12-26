---
name: 'Directed intersections in quasi-H-closed spaces'
kind: general
concerns:
  properties: [quasi-h-closed]
status: lean
lean: TopologyByExample.QuasiHClosedSpace.nonempty_sInter
---
## Statement

In a [quasi-H-closed](../properties/quasi-h-closed.md) space, every nonempty family
of closed sets directed downwards by inclusion, each having nonempty interior, has
nonempty intersection.

## Proof

If the intersection were empty, the complements of the closed sets would cover the
space. Finitely many of these complements would then have closures covering the space.
Take a member $F$ of the family contained in each of the corresponding closed sets,
using directedness and nonemptiness. Its interior misses every one of those closures,
a contradiction. $\blacksquare$
