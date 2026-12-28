---
name: 'Punctiform planar spaces have dimension at most one'
kind: general
status: lean
lean: TopologyByExample.CDHBernstein.planar
concerns:
  properties: [punctiform, dim-at-most-one, embeddable-in-euclidean-space]
---
## Statement

A second countable metric [punctiform](../properties/punctiform.md)
space that embeds in the real plane has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

Identify the space $X$ with its image. Let $S$ be the set of points
of $X$ having at least one rational coordinate. In $X\setminus S$
the open rectangles with rational endpoints cut out a clopen base.

Each rational vertical or horizontal line meets $S$ in a closed
subspace of $S$ which embeds in $\mathbb R$ and is punctiform.
Such a subset of the line contains no nondegenerate interval, so
the intervals with endpoints outside it cut out a clopen base.
The countable closed sum theorem for zero-dimensionality gives
a clopen base for $S$ as well.

Thus $X$ is the union of two zero-dimensional subspaces. By the
addition theorem for dimension in separable metric spaces, its
dimension is at most $0+0+1=1$. $\blacksquare$
