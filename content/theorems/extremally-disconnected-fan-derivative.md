---
name: Sets of nonisolated points are closed under extremal disconnectedness and fan tightness
kind: general
concerns: {properties: [extremally-disconnected, countable-closed-pseudocharacter, countable-fan-tightness, scattered]}
status: lean
lean: TopologyByExample.ExtremalFan.closed
---
## Statement

In an [extremally disconnected](../properties/extremally-disconnected.md)
space with [countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
and [countable fan tightness](../properties/countable-fan-tightness.md),
every set of nonisolated points is closed. In particular the nonisolated
points form a closed discrete subspace.

## Proof

Fix $x$. The complement of $\{x\}$ is covered by the complements of
the closures of countably many open neighbourhoods of $x$. These
complements are clopen by extremal disconnectedness. Subtracting
earlier pieces gives a clopen partition $(V_n)$ of the punctured space,
allowing empty pieces.

If $x\in\overline A\setminus A$, apply fan tightness to the sets
$A\setminus\bigcup_{i<n} V_i$. The union $F$ of the finite selections
still has $x$ in its closure, and $F\cap V_i$ is finite since only
the first $i+1$ selections can contribute to it.

Suppose every point of $A$ is nonisolated. Then every open neighbourhood
of $x$ also meets the complement of $F\cup\{x\}$. Indeed it meets $F$
at some $y\in V_i$, and its intersection with $V_i$ cannot be finite
since $y$ is nonisolated and the space is Hausdorff. Apply the same
selection to that complement to get a set $G$ disjoint from $F$, again
meeting each piece finitely and having $x$ in its closure.

In each $V_i$ separate the two finite traces by disjoint open subsets of $V_i$.
The space is Hausdorff since the defining neighbourhoods of a point
have closures missing any given other point. Taking unions gives
disjoint open neighbourhoods of $F$ and $G$. Their closures both
contain $x$, contrary to extremal disconnectedness. $\blacksquare$
