---
name: Clopen separation on a graph descends to the space of colours
kind: general
concerns: {properties: [p-space, baire, strongly-zero-dimensional]}
status: lean
lean: TopologyByExample.ColourGraph.GraphMap.Full.descend
---
## Statement

Let $D$ be a nonempty [Baire](../properties/baire.md) [P-space](../properties/p-space.md) and $Y$ a regular second-countable
space. Suppose $X\subseteq D\times Y$ is a graph on which every
vertical value occurs over each nonempty open subset of $D$. Write
$q:X\to Y$ for the second projection. If $q^{-1}(S)$ and $q^{-1}(T)$
are separated by a clopen subset of $X$, then $S$ and $T$ are
separated by a clopen subset of $Y$.

## Proof

Over some nonempty open subset of $D$ the clopen separator is
[determined by a clopen set $V$ in $Y$](dense-colour-graph-local-clopen.md).
Every colour occurs over that open subset, so the inclusions defining
the separator give $S\subseteq V$ and $T\cap V=\varnothing$. $\blacksquare$
