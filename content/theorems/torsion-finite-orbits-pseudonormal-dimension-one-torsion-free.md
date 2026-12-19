---
name: Torsion-free fundamental groups in dimension at most one under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, dim-at-most-one]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.OrbitMinima.torsionFreeFundamentalGroup
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space $X$ with
[dimension at most one](../properties/dim-at-most-one.md),
[finitely many orbits](../properties/finitely-many-orbits.md) and
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

As in the [asphericity proof](torsion-finite-orbits-pseudonormal-dimension-one-aspherical.md),
there is a homotopy equivalence $X\to Y$ with $Y$ Hausdorff of dimension
at most one. Its [fundamental groups are torsion-free](weak-hausdorff-dimension-one-torsion-free.md).
The homotopy equivalence identifies the fundamental groups at
corresponding basepoints. $\blacksquare$
