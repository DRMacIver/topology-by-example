---
name: Dimension at most one by splitting the vertical factor of a graph
kind: general
concerns: {properties: [dim-at-most-one, zero-dimensional, p-space, baire, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.dimension_one
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) of size at most
$\mathfrak c$ in which each nowhere dense set has a clopen
neighbourhood inside every prescribed open neighbourhood. Let $Y$ be
[regular](../properties/regular.md) and
[second countable](../properties/second-countable.md), and suppose $Y$
is the union of two [zero-dimensional](../properties/zero-dimensional.md)
subspaces. Then every subspace $X\subseteq D\times Y$ on which the
first projection is injective has
[covering dimension at most one](../properties/dim-at-most-one.md).

## Proof

The graph is [completely normal](graph-over-baire-p-space-completely-normal.md).
Pull the two subspaces of $Y$ back along the vertical projection.
Each preimage is itself a graph in a product with
zero-dimensional vertical factor, hence
[ultraparacompact](graph-over-small-baire-p-space-zero-dimensional-vertical.md).
The [two-subspace dimension bound](completely-normal-union-two-ultraparacompact.md)
applies. $\blacksquare$
