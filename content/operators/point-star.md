---
name: Star of pointed copies
arity: 1
lean: TopologyByExample.PointStar {arg1}
notation: 'S({arg1})'
phrase: the star of pointed copies of {arg1}
---
## Definition

The **star of pointed copies** $S(X)$ has an isolated point $c$, the hub,
and a disjoint copy of $X$ for each pair $(n,p)\in\mathbb N\times X$.
Call this copy a branch and mark the point corresponding to $p$.
A set is open if its trace on every branch is open in $X$ and it contains
$c$ whenever it contains any marked point. These requirements are
preserved by arbitrary unions and finite intersections and hold for
the empty set and the whole space.

## Notes

Each branch together with the hub forms an open set, called a spoke.
Distinct spokes meet just at the hub, which specialises to each marked
point. Every branch is a [retract](../theorems/point-star-retract.md).
The construction [preserves the fixed-point property](../theorems/point-star-fixed-point-property.md)
for $T_1$ spaces, while a nonzero homology group in positive degree
[prevents finite generation](../theorems/point-star-finite-generation.md)
of the corresponding group of the star.
