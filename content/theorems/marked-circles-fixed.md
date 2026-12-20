---
name: Fixed points on finitely many marked circles
kind: general
concerns:
  properties: [fixed-point-property, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedCoarsening.circles_fixed_iff
---
## Statement

On a nonempty finite disjoint union of [circles](../spaces/circle/index.md)
mark finitely many points. Retain the old open sets missing the marks
and the old open sets with countable complement.

* The [fixed-point property](../properties/fixed-point-property.md)
  holds exactly when there is one mark in total.
* The [homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md)
  holds exactly when precisely one circle has a single mark.

## Proof

*Homeomorphisms.* The [orbit criterion](marked-circles-orbits.md)
gives a common fixed point when just one circle has a single mark.
Conversely, represent each circle with $n>0$ marks so that the marks
are the $n$th roots of unity. Such a reparametrisation is obtained by
sending one mark to $1$ and matching the remaining points in order on
the punctured circles. If two or more circles are singly marked, permute
all singly marked circles cyclically using the identity in circle
coordinates. Rotate every multiply marked circle by one step of its
polygon and each unmarked circle by a half turn. This works also if no
circle is singly marked. The resulting homeomorphism preserves the
marking, so remains a homeomorphism and has no fixed point.

*Continuous maps with one mark.* If a continuous map moves the sole mark,
the [map criterion](marked-coarsening-maps.md) gives old continuity and
a cocountable fibre. This fibre is old closed and dense, since every
nonempty old open set contains an arc. Thus the map is constant and
fixes its value.

*Other markings.* The homeomorphism argument leaves only the case of
one singly marked circle and at least one further marked circle. Keep
the roots-of-unity coordinates used above. Choose
two distinct marked circles, send the first to the second and every
other circle to the first. On a circle with $n>0$ marks use $z\mapsto z^n$
in the target circle, and on unmarked circles use the identity in circle
coordinates. This map is old continuous, has finite fibres and sends
marks to marks. By the map criterion it is continuous in the coarsening,
and it moves every point. $\blacksquare$
