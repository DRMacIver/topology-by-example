---
name: Vanishing Euler characteristic in collectionwise Hausdorff H-spaces with finitely many orbits and periodic homeomorphisms
kind: implication
hypotheses: [semilocally-contractible, path-connected, h-space, ~rationally-acyclic, finite-dimensional, collectionwise-hausdorff, t0, torsion-homeomorphism-group, finitely-many-orbits]
conclusion: euler-characteristic-zero
status: lean
lean: TopologyByExample.HSpaceEuler.closures
lean_proof: "TopologyByExample.HSpaceEuler.closures h1 h4 .cwh_orbits"
---
## Statement

Let $X$ be a [path connected](../properties/path-connected.md),
[semilocally contractible](../properties/semilocally-contractible.md)
[H-space](../properties/h-space.md) of
[finite dimension](../properties/finite-dimensional.md).
Suppose $X$ is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).
Assume also that $X$ is [$T_0$](../properties/t0.md) with a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
and [finitely many homeomorphism orbits](../properties/finitely-many-orbits.md).
If $X$ is not [rationally acyclic](../properties/rationally-acyclic.md),
then its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

Every point $x$ has a
[minimal specialisation](torsion-finite-orbits-minimal-specialisation.md)
$y\in\overline{\{x\}}$, one for which all points of $\overline{\{y\}}$
are indistinguishable from $y$. Since $X$ is $T_0$, the point $y$ is closed.

Adjoin a closed point to a closed discrete set missing it. The
result is still closed discrete. Expand its points to pairwise
disjoint open sets and unite all those belonging to the original
set to separate it from the added point.
The standard simplex is compact and metrizable, hence sequential.
Thus every singular simplex has
[image with compact closure](compact-closures-of-sequential-images.md).

For finitely many singular simplices, the union $K$ of the
closures of their images is therefore compact and closed.
Choose finitely many members of the assigned open cover covering
$K$ and add $X\setminus K$. If $d$ bounds the covering dimension,
shrink this finite cover to multiplicity at most $d+1$. Discard
the set corresponding to $X\setminus K$. The remaining sets still
cover $K$, giving the bound in the
[criterion for H-spaces](h-space-euler-bounded-refinements.md). $\blacksquare$
