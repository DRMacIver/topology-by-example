---
name: Countable products of developable spaces
kind: general
concerns:
  properties: [developable]
status: lean
lean: TopologyByExample.Develop.developable_pi
---
## Statement

Every countable product of [developable spaces](../properties/developable.md)
is developable.

## Proof

Write $\mathcal V_{i,k}$ for the $k$th cover of a development in the
$i$th factor. For each finite set of pairs $(i,k)$ take the cover by
intersections of cylinders obtained by choosing a member of each
specified cover. There are only countably many finite tests.

Given a point and a basic neighbourhood, choose, for each restricted
coordinate, a level whose star at that coordinate is contained in the
prescribed neighbourhood. The corresponding test gives a cover whose
star at the point lies in the basic neighbourhood. Indeed, a member
containing the point projects in each tested coordinate into a chosen
cover member containing that coordinate. $\blacksquare$
