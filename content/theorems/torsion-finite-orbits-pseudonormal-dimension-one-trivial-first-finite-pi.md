---
name: Finite fundamental groups from vanishing first homology under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, dim-at-most-one, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.OrbitMinima.finite_of_trivial
---
## Statement

If a [pseudonormal](../properties/pseudonormal.md) space $X$ with
[dimension at most one](../properties/dim-at-most-one.md),
[finitely many orbits](../properties/finitely-many-orbits.md) and
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [trivial first homology](../properties/trivial-first-homology.md),
then its [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

As in the [asphericity proof](torsion-finite-orbits-pseudonormal-dimension-one-aspherical.md),
there is a homotopy equivalence $X\to Y$ with $Y$ Hausdorff of dimension
at most one. The first homology of $Y$ also vanishes, so its
[fundamental groups are finite](weak-hausdorff-dimension-one-trivial-first-finite-pi.md).
The homotopy equivalence identifies them with the fundamental groups
of $X$ at corresponding basepoints. $\blacksquare$
