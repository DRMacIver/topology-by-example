---
name: Completely Baire graphs over nodec P-spaces
kind: general
concerns: {properties: [completely-baire, baire, p-space, nodec, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.completely_baire
---
## Statement

Let $D$ be a [P-space](../properties/p-space.md) with
[every nowhere dense set closed](../properties/nodec.md).
Let $Y$ be [regular](../properties/regular.md),
[second countable](../properties/second-countable.md) and
[completely Baire](../properties/completely-baire.md).
Let $X\subseteq D\times Y$ be a subspace on which the first
projection is injective. Suppose that every $y\in Y$ is the second
coordinate of a point of $X$ over each nonempty open subset of $D$.
Then $X$ is completely Baire.

## Proof

The space $D$ is an [almost P-space](p-space-implies-almost-p-space.md),
so it is [Baire](nodec-almost-p-space-imply-baire.md).

Let $F$ be closed in $X$. Write $X\setminus F$ as the union of
traces of countably many open rectangles, grouping them by a
countable vertical base. The union $E$ of the boundaries of their
horizontal sides is closed by the P-space property and nowhere
dense by Baire.

At each $d\notin E$ take a common open neighbourhood $H$ on
which membership in the horizontal sides is constant, using the
P-space property again. Over $H$ the set $F$ is given by requiring
the vertical coordinate to lie in one fixed closed set $T\subseteq Y$.
Thus this part of $F$ is a graph over the Baire P-space $H$
with all values in the Baire space $T$ occurring over every
nonempty open subset of $H$. The [Baire theorem for graphs](dense-colour-graph-baire.md)
applies.

Given a nonempty relatively open subset of $F$, if it meets one of
these strips, intersect any countably many dense open requirements
there using Baire. Otherwise it lies over $E$. Every subset of $E$
is closed, so $E$ is discrete and the graph above it is discrete.
The given open set therefore contains an isolated point of $F$,
which meets every dense open requirement. $\blacksquare$
