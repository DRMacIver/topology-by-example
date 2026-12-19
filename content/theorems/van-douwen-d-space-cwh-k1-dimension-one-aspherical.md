---
name: Asphericity for collectionwise Hausdorff compactly coherent D-spaces of dimension at most one
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, k1-space, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_aspherical
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each point $x$ [specialises to a closed point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md)
$r(x)$. Two distinct closed points have disjoint neighbourhoods by
collectionwise Hausdorffness, so $r(x)$ is unique and the subspace $Y$
of closed points is Hausdorff.

To prove continuity of $r$, test on a compact set $K$. Let $U$ be an
open subset of $X$ containing $r(x)$ for some $x\in K$. The set
$F=\overline K\setminus U$ is compact since
[compact sets have compact closures](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
Each $y\in F$ has $r(y)\in F$, so disjoint open neighbourhoods of
$r(x)$ and $r(y)$ separate $r(x)$ from $y$. Finitely many of the latter
neighbourhoods cover $F$. Intersect the corresponding neighbourhoods
of $r(x)$ to obtain an open set $V$ containing $x$ whose closure misses
$F$. For $z\in V\cap K$ we have $r(z)\in\overline V\cap\overline K$,
hence $r(z)\in U$. Thus $r$ is continuous on $K$, and compact coherence
makes it continuous on $X$.

The [retract](retract-covering-dimension.md) $Y$ has dimension at most
one. The inclusion is a homotopy inverse to $r$. Keep each point fixed
until the last instant, then move it to its closed specialisation.
Continuity at the last instant follows from continuity of $r$ and the
fact that each open set containing $r(z)$ contains $z$.

All [higher homotopy groups of $Y$](weak-hausdorff-dimension-one-aspherical.md)
vanish. The homotopy equivalence induces isomorphisms on these groups
at each basepoint. $\blacksquare$
