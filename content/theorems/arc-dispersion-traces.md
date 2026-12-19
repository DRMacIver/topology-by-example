---
name: "Neighbourhood traces on a dispersion set distinguish points joined by arcs"
kind: general
concerns:
  properties: [arc-connected, totally-disconnected, has-countable-dispersion-set]
status: lean
lean: TopologyByExample.ArcDispersionTraces.injective
---
## Statement

Let $X$ be [arc-connected](../properties/arc-connected.md). Let
$D\subseteq X$ be a dispersion set, so that $X\setminus D$ is
totally disconnected. Then
$$
x\longmapsto\{U\cap D: U\text{ is open in }X,\ x\in U\}
$$
is injective.

## Proof

For distinct $x,y$ choose an embedded arc $p$ from $x$ to $y$.
There are open neighbourhoods $U,V$ of $x,y$ respectively with
disjoint inverse images under $p$. If the two trace families
coincide, an open neighbourhood $W$ of $x$ satisfies
$W\cap D=V\cap D$. Then $p^{-1}(U\cap W)$ is a neighbourhood of
zero missing $p^{-1}(D)$. A nondegenerate initial subinterval
would have connected image in the complement of $D$, a contradiction.

As a consequence $|X|\le 2^{2^{|D|}}$, since the map takes its
values in the power set of the power set of $D$. $\blacksquare$
