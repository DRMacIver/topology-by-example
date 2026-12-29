---
name: A common open subset of all neighbourhoods of a point
kind: general
concerns: {properties: [hereditarily-separable, almost-p-space, countable-pi-character]}
status: lean
lean: TopologyByExample.AlmostPSpace.interior_specializes_nonempty
---
## Statement

Let $X$ be a [hereditarily separable](../properties/hereditarily-separable.md)
[almost P-space](../properties/almost-p-space.md). For each $x\in X$,
the intersection $K(x)$ of all open neighbourhoods of $x$ has
nonempty interior.

## Proof

Choose a countable dense subset $D$ of $X\setminus K(x)$. For each
$d\in D$ choose an open neighbourhood $U_d$ of $x$ missing $d$.
The intersection $\bigcap_{d\in D} U_d$ is a $G_\delta$ containing
$x$, so it has nonempty interior. This interior misses $D$ and
hence misses its closure, which contains $X\setminus K(x)$.
Thus $K(x)$ contains a nonempty open set. $\blacksquare$
