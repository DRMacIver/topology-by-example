---
name: A homeomorphism without fixed points moves a generic point and a closed point through four points
kind: general
concerns:
  properties: [has-generic-point, has-closed-point, homeomorphism-fixed-point-property, at-least-four-points]
status: lean
lean: TopologyByExample.four_points_of_generic_closed
---
## Statement

If $h$ is a homeomorphism of a space onto itself without fixed points,
$g$ is a [generic point](../properties/has-generic-point.md) and $c$ is
a [closed point](../properties/has-closed-point.md), then
$\{g,h(g),c,h(c)\}$ has four elements.

## Proof

The image of a dense singleton is dense, and the image of a closed
singleton is closed. Thus $g,h(g)$ are two distinct generic points,
and $c,h(c)$ are two distinct closed points. A point common to the two
pairs would form a dense closed singleton, making the whole space a
singleton. This is impossible since $h$ moves $g$. $\blacksquare$
