---
name: Arcless resolution of Pol's compactum
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
  lean_proof: "@Nontrivial.to_nonempty _ TopologyByExample.ArclessPol.nontrivial"
- condition: nontrivial
  status: lean
  lean: TopologyByExample.ArclessPol.nontrivial
lean:
  type: TopologyByExample.ArclessPol.Space
  module: TopologyByExample.Spaces.ArclessPol
forms:
  subject: the arcless resolution of Pol's compactum
---
## Definition

Let $K$ be [Pol's compactum](../pol-compactum/index.md) and $M$ its copy of the [Rubin–Schori–Walsh space](../rsw-space/index.md). Choose a continuous surjection $q$ from the Cantor set $C\subseteq[0,1]$ onto $K$ and an embedding $e$ of $K$ into the Hilbert cube. Form the image $Y$ of $C\times[0,1]$ under
$$
(c,t)\longmapsto \bigl(t,t(1-t)c,(1-t)e(q(c))\bigr).
$$
Identify $K$ with the base at $t=0$.

Cover $Y\setminus M$ by a point-finite sequence of closed sets, each with finitely many continuous real coordinates separating its points. Above the base take the bands $n t\le 1\le(n+1)t$ for $n\ge 0$ and use the first two coordinates. On $K\setminus M$ fix the last positive distance coordinate $d_m$ in Pol's construction and require $k\le 1/d_m\le k+1$ for an integer $k\ge 0$. Both coordinate sequences vanish beyond $m$, so their initial segments suffice. Take as **cuts** all the closed sets of the cover and all rational level sets of each of their separating coordinates on the corresponding set. Keep separate indices for repeated cuts. A point lies in only finitely many pieces and on at most one rational level of each of their coordinates. Index the cuts by $i\in\mathbb N$ and write each as the zero set of a continuous $u_i:Y\to[0,1]$.

To define a map $b:G\to[0,1]$, start with the interval and mark $0$. At each step choose a compatible metric on the current space $A$ and let $D$ be its marked set. Pass to the closed subspace of $A\times[-1,1]^D$ given by
$$
h_p=\sin(1/d(x,p))\qquad (p\in D,\ x\ne p).
$$
Over $p$ the coordinate $h_p$ ranges freely. Mark the points of rational height in each such interval. Take the inverse limit $G$ under the projections that forget the heights, with $b$ the projection to the first interval.

The **arcless resolution of Pol's compactum** is the subspace
$$
\{(y,(z_i))\in Y\times G^{\mathbb N}: b(z_i)=u_i(y)\text{ for every }i\}.
$$

## Description

This [compact](compact.md) [metrizable](metrizable.md) space is [connected](connected.md), yet [every path is constant](totally-path-disconnected.md). It is [weakly infinite-dimensional](weakly-infinite-dimensional.md). Over $M$ the projection is a homeomorphism, so the space is [not countable-dimensional](countable-dimensional.md).
