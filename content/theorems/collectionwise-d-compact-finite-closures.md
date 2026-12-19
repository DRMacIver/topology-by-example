---
name: Compactness from closures of finite subfamilies in collectionwise Hausdorff D-spaces
kind: general
concerns:
  properties: [collectionwise-hausdorff, van-douwen-d-space, compact]
status: lean
lean: TopologyByExample.CoverGames.compact_of_finite_dense
---
## Statement

Let $X$ be a [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md).
Suppose $S\subseteq X$ is closed and every open cover of $X$ has
a finite subfamily whose union has closure containing $S$. Then
$S$ is compact.

## Proof

Each $x\in X$ specialises to a closed point $p$. Indeed, assign
$X$ to points of $\overline{\{x\}}$ and its complement to all other
points. A closed discrete kernel must meet $\overline{\{x\}}$ to
cover $x$, and its points are closed.

Let $D$ be a closed discrete subset of $S$, hence also of $X$.
For each $x$ adjoin its closed specialisation $p$ to $D$. This
preserves closed discreteness. Expand the resulting set by disjoint
open neighbourhoods. The neighbourhood of $p$ contains $x$ and its
closure meets $D$ at most at $p$. These neighbourhoods cover $X$,
so finitely many of their closures cover $S$. Thus $D$ is finite.

Given an open cover of $S$ by ambient open sets, assign a covering
member to each point of $S$ and $X\setminus S$ elsewhere.
A closed discrete kernel meets $S$ in a closed discrete subset of
$S$, hence in finitely many points. Their assigned sets cover $S$. $\blacksquare$
