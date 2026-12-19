---
name: Semilocal simple connectivity from vanishing Euler characteristic under periodic homeomorphisms
kind: implication
hypotheses: [finitely-many-orbits, torsion-homeomorphism-group, pseudonormal, dim-at-most-one, euler-characteristic-zero]
conclusion: semilocally-simply-connected
status: lean
lean: TopologyByExample.OrbitMinima.semiSimple_of_euler
---
## Statement

If a [pseudonormal](../properties/pseudonormal.md) space $X$ with
[dimension at most one](../properties/dim-at-most-one.md),
[finitely many orbits](../properties/finitely-many-orbits.md) and
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
has [Euler characteristic zero](../properties/euler-characteristic-zero.md),
then $X$ is [semilocally simply connected](../properties/semilocally-simply-connected.md).

## Proof

As in the [asphericity proof](torsion-finite-orbits-pseudonormal-dimension-one-aspherical.md),
there is a homotopy equivalence $X\to Y$ with $Y$ Hausdorff of dimension
at most one. Homotopy equivalence preserves rational homology,
so $Y$ also has Euler characteristic zero. Hence $Y$ is
[semilocally simply connected](weak-hausdorff-dimension-one-euler-semilocal.md).

For each $x\in X$ pull a witnessing neighbourhood of its image
back to $X$. Any loop based at $x$ inside this preimage maps to a
loop that contracts in $Y$. Injectivity on fundamental groups gives
a contraction in $X$. $\blacksquare$
