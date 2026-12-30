---
name: Completely Baire graphs over nodec Baire P-spaces
kind: general
concerns: {properties: [completely-baire, baire, p-space, nodec, second-countable]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.completely_baire
---
## Statement

Let $D$ be a Baire P-space with every nowhere dense set closed.
Let $Y$ be regular, second countable and completely Baire.
Suppose $X\subseteq D\times Y$ is a graph such that all vertical
values occur over every nonempty open subset of $D$.
Then $X$ is [completely Baire](../properties/completely-baire.md).

## Proof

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
with all colours in the Baire space $T$ occurring over every
nonempty open subset of $H$. The [Baire theorem for graphs](dense-colour-graph-baire.md)
applies.

Given a nonempty relatively open subset of $F$, if it meets one of
these strips, intersect any countably many dense open requirements
there using Baire. Otherwise it lies over $E$. Every subset of $E$
is closed, so $E$ is discrete and the graph above it is discrete.
The given open set therefore contains an isolated point of $F$,
which meets every dense open requirement. $\blacksquare$
