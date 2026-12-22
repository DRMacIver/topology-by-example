---
name: Countable tightness from a $G_\delta$ diagonal and compact tests
kind: implication
hypotheses: [gdelta-space, gdelta-diagonal, k1-space]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.GDeltaSpace.countablyTight_of_k1_diagonal
---
## Statement

A [$k_1$-space](../properties/k1-space.md) that is a
[$G_\delta$ space](../properties/gdelta-space.md) and has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

The two $G_\delta$ conditions pass to subspaces. Every compact subspace
therefore has a [countable network](sigma-compact-gdelta-space-gdelta-diagonal-implies-countable-network.md)
and hence countable tightness. Indeed, choosing a point in each nonempty
intersection of a given set with a network member yields a countable
dense subset of that set.

For $A\subseteq X$ let $B$ be the union of the closures of all countable
subsets of $A$. Every countable subset of $B$ has its closure in $B$,
by taking the union of countably many witnessing subsets of $A$. Thus
$B\cap K$ is closed in each compact subspace $K$ by countable tightness
there. The $k_1$ property gives that $B$ is closed in $X$, so
$B=\overline A$. $\blacksquare$
