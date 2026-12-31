---
name: 'Compact point closures in finite dimension from periodic homeomorphisms with finitely many orbits'
kind: general
concerns: {properties: [finite-dimensional, finitely-many-orbits, torsion-homeomorphism-group, compact]}
status: lean
lean: TopologyByExample.Escape.orbit_points
---
## Statement

Let $X$ be [finite-dimensional](../properties/finite-dimensional.md)
with [finitely many orbits](../properties/finitely-many-orbits.md) and
a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Then every point of $X$ has compact closure.

## Proof

Write $q:X\to Y$ for the [Kolmogorov quotient](../operators/kolmogorov-quotient.md).
Each $x\in X$ has a [minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
$y\in\overline{\{x\}}$, so every point of $\overline{\{y\}}$ is
indistinguishable from $y$. Thus $q(y)$ is a closed point in the
closure of $q(x)$. Indeed, $q$ preserves and reflects specialisation
because the open sets of $X$ are exactly the preimages of open sets
of $Y$.

The quotient [has finite dimension](kolmogorov-quotient-covering-dimension.md),
so the existence of closed specialisations gives
[compact point closures](finite-dimensional-compact-point-closures.md)
in $Y$. An open cover of $\overline{\{x\}}$ descends to an open cover
of $\overline{\{q(x)\}}$, whose finite subcover pulls back to one of
$\overline{\{x\}}$. $\blacksquare$
