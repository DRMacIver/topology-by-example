---
name: 'Manifolds of covering dimension at most one are discrete or locally homeomorphic to the real line'
kind: implication
hypotheses: [topological-manifold, dim-at-most-one, ~discrete]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.LocalModels.charts_real_of_dimAtMostOne
---
## Statement

Every [topological manifold](../properties/topological-manifold.md) of [covering dimension at most one](../properties/dim-at-most-one.md) that is not [discrete](../properties/discrete.md) is [locally homeomorphic to the real line](../properties/locally-one-euclidean.md).

## Proof

Let $X$ be such a manifold and fix $n \ge 0$ such that every point of $X$ has an open neighbourhood homeomorphic to an open subset
of $\mathbb R^n$.

If $n = 0$, every point has an open neighbourhood with one point, so $X$ is discrete, which is excluded.

Suppose that $n \ge 2$. The space $X$ is nonempty, since the empty space is discrete. An open subset of $\mathbb R^n$ that is nonempty contains a
homeomorphic copy of the square $[0, 1]^2$, so $X$ contains one as well. This copy is compact and $X$ is Hausdorff, so the copy is closed in $X$.
Covering dimension at most one passes to a closed subspace $F$: extend a finite relatively open cover
$(F \cap U_i)_{i<m}$ of $F$, with $m \ge 1$, to the open cover $(U_i \cup (X \setminus F))_{i<m}$ of $X$, shrink that cover, and intersect the shrinking
with $F$. But [the square does not have covering dimension at most
one](../spaces/closed-square/dim-at-most-one.md). This is a contradiction.

So $n = 1$, and every point of $X$ has an open neighbourhood homeomorphic to an open subset of $\mathbb R$. $\blacksquare$
