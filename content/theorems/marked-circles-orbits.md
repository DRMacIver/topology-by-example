---
name: Homeomorphism orbits on finitely many marked circles
kind: general
concerns:
  properties: [finitely-many-orbits, open-orbits, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.MarkedCoarsening.orbit_iff
---
## Statement

Take a nonempty finite disjoint union $X$ of [circles](../spaces/circle/index.md)
and mark a finite set $A$ of points. Let $X[A]$ retain exactly the old
open sets that miss $A$ or have countable complement. Two points of
$X[A]$ lie in the same homeomorphism orbit if and only if their circles
contain the same number of marks and the two points are either both
marked or both unmarked.

## Proof

*Necessary conditions.* By [recognition of the marks](marked-coarsening-recognition.md),
every homeomorphism is an old homeomorphism preserving $A$, since the
finite set $A$ is closed. The old connected components are the circles,
so a homeomorphism carrying one point to another preserves both the
number of marks on their circles and their own marked status.

*Sufficiency.* Given the two points, represent each of their circles as the
one-point compactification of a line, taking the chosen point as infinity.
The two lines now have the same finite number of marks. Match them in
increasing order by a piecewise linear homeomorphism, interpolating
linearly between consecutive marks and using translations on the two
outer rays. For no marks use the identity. This homeomorphism extends
over infinity and matches the full sets of marks.

For two points on the same circle, use this homeomorphism there. For
two different circles, interchange them using the homeomorphism in one
direction and its inverse in the other. Fix the remaining circles
pointwise. The resulting homeomorphism preserves the marks, hence is
also a homeomorphism of the coarsening. $\blacksquare$
