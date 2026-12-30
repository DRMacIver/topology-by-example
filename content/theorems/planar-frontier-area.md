---
name: 'A neighbourhood area estimate from the length of the frontier'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.area_of_frontier_length
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and
$\mathcal H^1(\partial K)<\infty$, where $\mathcal H^1$ denotes
one-dimensional Hausdorff measure. For $\delta>0$ with
$2\delta\le|p-q|$ for some $p,q\in K$,
$$
 |U_\delta\setminus K|\le 9\pi\delta\,\mathcal H^1(\partial K),
$$
where $U_\delta$ denotes the open $\delta$-neighbourhood of $K$
and $|S|$ denotes planar area.

## Proof

*Length in each frontier ball.* Fix $x\in\partial K$. At least one
of $p,q$ is at distance at least $\delta$ from $x$. By connectedness
every circle about $x$ of radius $0<\rho<\delta$ meets $K$.
It also meets the closure of the complement, since that closure
is connected, contains $x$ and is unbounded. The circle is connected,
so it meets the frontier. Indeed otherwise its intersections with
the interiors of $K$ and of its complement would separate it.

Consequently the $1$-Lipschitz function $z\mapsto|z-x|$ sends
$\partial K\cap B(x,\delta)$ onto a set containing $(0,\delta)$.
Hausdorff length cannot increase under this map and agrees on
the line with ordinary length. Thus each such frontier ball
contains at least $\delta$ of length.

*Area of a cover.* Choose a maximal $2\delta$-separated subset
$F$ of $\partial K$. This can be done greedily, since compactness
gives a finite cover by open $\delta$-balls each containing at most
one chosen point. The open $\delta$-balls about $F$ are disjoint.
By the length estimate,
$$
 \delta\,\#F\le\mathcal H^1(\partial K).
$$
The open $2\delta$-balls about $F$ cover $\partial K$. Every
$z\in U_\delta\setminus K$ is within $\delta$ of a frontier point,
by taking a segment from $z$ to a point of $K$ less than $\delta$
away and stopping at its first meeting with $K$. Hence the
$3\delta$-balls about $F$ cover $U_\delta\setminus K$.
Their total area is at most
$9\pi\delta^2\,\#F\le9\pi\delta\,\mathcal H^1(\partial K)$.
$\blacksquare$
