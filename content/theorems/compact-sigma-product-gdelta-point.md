---
name: 'Compact spaces that inject into a $\Sigma$-product have a $G_\delta$ point'
kind: general
concerns: {properties: [compact, corson-compact, gdelta-points, t1]}
status: lean
lean: TopologyByExample.Independence.sparse_gdelta
---
## Statement

Let $K$ be a nonempty [compact](../properties/compact.md) space. Suppose it
admits a continuous injection into $\prod_{i\in I}Y_i$, where each $Y_i$ is
[$T_1$](../properties/t1.md) with
[$G_\delta$ points](../properties/gdelta-points.md). Fix a base point
$b_i$ in each factor. If every image point differs from $b$ in at most
countably many coordinates, then $K$ has a $G_\delta$ point.

## Proof

Write $x_i$ for the image coordinates of $x\in K$. Order points by extension
of their nonbase values, so $x\le y$ means that $y_i=x_i$ whenever
$x_i\ne b_i$. The principal upper sets are closed by the $T_1$ hypothesis.
For each chain these sets are nested and nonempty, hence have nonempty
intersection by compactness. Zorn's lemma gives a maximal point $x$.

Its upper set is the singleton $\{x\}$. It is an intersection of the sets
$\{y:y_i=x_i\}$ over the countable support of $x$. Each of these is a
$G_\delta$ by continuity, proving the claim. $\blacksquare$

A [Corson compact](../properties/corson-compact.md) space embeds in such a
subspace of a power of $\mathbb R$, with base point $0$. So every nonempty
Corson compact space has a $G_\delta$ point.
