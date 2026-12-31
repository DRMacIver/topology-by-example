---
name: When a clopen subset of a graph depends locally on the vertical coordinate
kind: general
concerns: {properties: [p-space, baire, second-countable, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.local_clopen
---
## Statement

Let $D$ be a [Baire](../properties/baire.md) [P-space](../properties/p-space.md) and $Y$ a regular second-countable space.
Suppose $X\subseteq D\times Y$ is a graph and for every $y\in Y$
the horizontal projection of $X\cap(D\times\{y\})$ is dense in $D$.
For each clopen $A\subseteq X$ and each nonempty open $W\subseteq D$
there is a nonempty open $U\subseteq W$ and a clopen $V\subseteq Y$
such that
$$
(d,y)\in A\iff y\in V\qquad((d,y)\in X,\ d\in U).
$$

## Proof

For $A$ and $X\setminus A$ take the two countable lists of open
rectangles from the [rectangle argument](graph-over-baire-p-space-completely-normal.md).
Each list describes its own side exactly on the graph. Choose
$d\in W$ outside every horizontal boundary by Baire. For each
horizontal set $H$ on the lists take $H$ if $d\in H$, and
$D\setminus\overline H$ otherwise. Their common intersection with
$W$ is an open neighbourhood $U$ of $d$ by the P-space property.

Over $U$ each rectangle either misses the entire strip or imposes
only its vertical condition. Thus the two sides are given by two
vertical open sets. Every $y\in Y$ occurs in the graph over $U$,
so these open sets are complementary in $Y$. $\blacksquare$
