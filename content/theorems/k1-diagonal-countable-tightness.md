---
name: Countable tightness in $k_1$-spaces with a $G_\delta$ diagonal
kind: implication
hypotheses: [k1-space, gdelta-diagonal]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.GDeltaSpace.countablyTight_of_k1_diagonal
---
## Statement

Every [$k_1$-space](../properties/k1-space.md) with a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) has
[countable tightness](../properties/countable-tightness.md).

## Proof

Each compact subspace has a
[countable network](compact-subspace-diagonal-network.md), so every
subset of it has a countable dense subset. In particular each
compact subspace has countable tightness.

For $A\subseteq X$ let $B$ be the union of the closures of countable
subsets of $A$. Each countable subset of $B$ has its closure in $B$,
by uniting countably many witnesses. Thus for compact $K$, every
countable subset of $B\cap K$ has its closure in $K$ contained in
$B\cap K$. Countable tightness in $K$ makes $B\cap K$ closed in $K$.
Compact coherence gives that $B$ is closed, so $B=\overline A$. $\blacksquare$
