---
name: Moving points along connected subsets with finitely many points fixed
kind: general
concerns:
  properties: [separable, countable-dense-homogeneous, connected]
status: lean
lean: TopologyByExample.HomogeneousCut.move_off
---
## Statement

Let $X$ be separable and
[countable dense homogeneous](../properties/countable-dense-homogeneous.md).
For a finite subset $F$, any two points in a connected subset of
$X\setminus F$ can be matched by a homeomorphism of $X$ fixing $F$
pointwise.

## Proof

The orbit of the first point under all such homeomorphisms and
its complement in $X\setminus F$ are
[open](separable-cdh-finite-invariant.md) by invariance. A connected
set meeting the orbit must lie in it. $\blacksquare$
