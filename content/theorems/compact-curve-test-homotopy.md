---
name: "One-dimensional factorisation up to homotopy suffices for homotopy and homology"
kind: general
concerns:
  properties: [aspherical, torsion-free-fundamental-group, torsion-free-homology, dim-at-most-one, t2]
status: lean
lean: TopologyByExample.CurveTests.conclusion
---
## Statement

Suppose every continuous map to $X$ from a compact metrizable locally
connected space is homotopic to a composite of continuous maps through
a Hausdorff space of [dimension at most one](../properties/dim-at-most-one.md).
Then $X$ is [aspherical](../properties/aspherical.md). All its fundamental
groups and integral singular homology groups are torsion-free, and
$H_j(X;\mathbb Z)=0$ for $j\ge2$.

## Proof

The hypothesis says $X$ passes the
[compact factorisation test](compact-test-iteration.md) for the class
of Hausdorff spaces of dimension at most one. These spaces are weak
Hausdorff, since compact sets in them are closed. They have
[vanishing higher homotopy](weak-hausdorff-dimension-one-aspherical.md)
and [torsion-free fundamental groups](weak-hausdorff-dimension-one-torsion-free.md).
Transfer each [homotopy degree](compact-test-homotopy.md) and each
[positive power relation](compact-test-powers.md) separately.

The intermediate spaces also have [torsion-free integral homology
vanishing above degree one](compact-test-curve-homology.md), since
each map to such a space factors through the space itself.
For $j>0$, lift a class in $H_j(X;\mathbb Z)$ together with a
[relation](compact-test-homology.md) $mv=0$ to an intermediate space.
For $m>0$ the lift vanishes, and for $j\ge2$ the lift vanishes even
with $m=0$. In either case $v=0$. Degree zero is free abelian on path
components. $\blacksquare$
