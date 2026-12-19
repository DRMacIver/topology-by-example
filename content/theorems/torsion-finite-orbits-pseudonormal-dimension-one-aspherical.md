---
name: Asphericity in dimension at most one under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.OrbitMinima.aspherical
---
## Statement

Every [pseudonormal](../properties/pseudonormal.md) space $X$ with
[dimension at most one](../properties/dim-at-most-one.md),
[finitely many orbits](../properties/finitely-many-orbits.md) and
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [aspherical](../properties/aspherical.md).

## Proof

The [compact point closure argument](torsion-finite-orbits-pseudonormal-compact-closures.md)
gives compactness of singleton closures and finiteness of all classes
of topologically indistinguishable points. Hence the
[closed points of the Kolmogorov quotient](pseudonormal-countable-classes-retraction.md)
form a Hausdorff retract $Y$ of the quotient, homotopy equivalent to $X$.
A section identifies the quotient with a retract of $X$, so
[$Y$ has dimension at most one](retract-covering-dimension.md).

All [higher homotopy groups of $Y$ vanish](weak-hausdorff-dimension-one-aspherical.md).
Homotopy equivalence gives the same conclusion for $X$. $\blacksquare$
