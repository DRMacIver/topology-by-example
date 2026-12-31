---
name: Small fixed-point-free motions in dimension three
kind: general
concerns: {properties: [locally-n-euclidean, metrizable, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.FinitelyTriangulable.small_motion_of_three
---
## Statement

If a metric space $(X,d)$ has a [finite triangulation](../glossary/simplicial-complex.md)
and is [locally Euclidean](../properties/locally-n-euclidean.md) of
dimension three, then for every $\varepsilon>0$ there is an isotopy
$H_t$ from the identity with
$$
0<d(H_t(x),x)<\varepsilon\qquad (x\in X,\ 0<t\le1).
$$

## Proof

Take the [isotopy $G_t$ moving every point at every positive time](triangulated-three-manifold-motion.md).
A finite triangulation gives a finite cover by compact simplices,
so $X$ is compact. The closed set of pairs $(t,x)$ in $[0,1]\times X$
with $d(G_t(x),x)\ge\varepsilon$ is compact. Its projection to $[0,1]$
is closed and misses zero, so some interval $[0,a]$ with $0<a\le1$
misses it. Set $H_t=G_{at}$. Rescaling time preserves joint continuity
for both the maps and their inverses. The new time is positive whenever
$t>0$, so this restriction introduces no fixed points. $\blacksquare$
