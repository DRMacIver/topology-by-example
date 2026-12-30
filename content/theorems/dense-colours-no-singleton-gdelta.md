---
name: Two points of the same colour in every nonempty Gδ set
kind: general
concerns: {properties: [p-space, t1, gdelta-points]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.same_colour
---
## Statement

Let $D$ be a $T_1$ [P-space](../properties/p-space.md) and $Y$ have at least two points.
Let $X\subseteq D\times Y$ be a graph on which every vertical
value occurs over every nonempty open subset of $D$. Each $G_\delta$
set in $X$ containing $(d,y)$ also contains a different point
$(d',y)$.

## Proof

Write the set as a countable intersection of open sets. In each
take the trace of an open rectangle about $(d,y)$. The intersection
$U$ of the horizontal sides is a neighbourhood of $d$ by the
P-space property. It contains points other than $d$, since at least two
colours occur over $U$ and the first projection is injective. Now
$U\setminus\{d\}$ is nonempty and open, so there is a point of
colour $y$ above it. This point lies in all the rectangles. $\blacksquare$
