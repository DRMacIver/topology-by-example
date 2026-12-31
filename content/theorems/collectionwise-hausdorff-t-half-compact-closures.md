---
name: 'Compact sets in collectionwise Hausdorff $T_{1/2}$ spaces have compact closure'
kind: general
concerns:
  properties: [collectionwise-hausdorff, t-half, compact]
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.compact_closure_half
---
## Statement

In a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_{1/2}$](../properties/t-half.md) space, every
[compact](../properties/compact.md) subset $K$ has compact closure.

## Proof

We show that $D=\overline K\setminus K$ is discrete.
All its points are closed since none is isolated in the ambient space.
Fix $y\in D$ and put $E=\{x\in K:y\in\overline{\{x\}}\}$.
Each point of $E$ is isolated, since it is not closed. Thus $K\setminus E$
is compact. Every point there has a
[closed specialisation](t-half-closed-specialisations.md) distinct from $y$.
Disjoint open neighbourhoods of the two closed points separate the
original point from $y$. By compactness, some open neighbourhood $U$
of $y$ misses $K\setminus E$.

If $z\in D\cap U$ differs from $y$, separate $z$ and $y$ by disjoint
open neighbourhoods. The one at $y$ contains $E$. Intersecting the
one at $z$ with $U$ gives a neighbourhood of $z$ missing $K$, a
contradiction.

Now take any open cover of $\overline K$ and cover $K$ by finitely
many members. What remains is closed in $\overline K$ and discrete
as a subset of $D$. It is finite by
[countable compactness of $\overline K$](collectionwise-hausdorff-countably-compact-closures.md),
so finitely many more members finish the cover. $\blacksquare$
