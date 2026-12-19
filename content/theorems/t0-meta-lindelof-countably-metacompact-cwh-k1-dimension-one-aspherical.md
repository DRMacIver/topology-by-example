---
name: Asphericity for countably metacompact meta-Lindelöf collectionwise Hausdorff compactly coherent T₀ spaces of dimension at most one
kind: implication
hypotheses: [t0, countably-metacompact, meta-lindelof, collectionwise-hausdorff, k1-space, dim-at-most-one]
conclusion: aspherical
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.meta_aspherical
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[compactly coherent](../properties/k1-space.md) [$T_0$](../properties/t0.md) space
of [dimension at most one](../properties/dim-at-most-one.md)
is [aspherical](../properties/aspherical.md).

## Proof

Each point $x$ [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
$r(x)$. Two distinct closed points have disjoint neighbourhoods by
collectionwise Hausdorffness, so $r(x)$ is unique and the subspace $Y$
of closed points is Hausdorff.

To prove continuity of $r$, test on a compact set $K$. Let $U$ be an
open subset of $X$ containing $r(x)$ for some $x\in K$. The set
$F=\overline K\setminus U$ is compact since
[compact sets have compact closures](t0-meta-lindelof-countably-metacompact-cwh-weak-implies-locally-relatively-compact.md).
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
