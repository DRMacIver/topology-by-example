---
name: Small isotopies without fixed points on closed three-manifolds
kind: general
concerns: {properties: [compact, t2, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.motion_in_of_three
---
## Statement

Let $X$ be [compact](../properties/compact.md),
[Hausdorff](../properties/t2.md) and
[locally homeomorphic to $\mathbb R^3$](../properties/locally-n-euclidean.md).
For each open neighbourhood $W$ of the diagonal in $X\times X$
there is an isotopy $H_t$ from the identity satisfying
$$
(x,H_t(x))\in W\quad(0\le t\le1),\qquad
H_t(x)\ne x\quad(0<t\le1)
$$
for every $x\in X$.

## Proof

Choose a [finite triangulation](closed-three-manifold-triangulation.md)
and use the [isotopy $G_t$ for triangulated three-manifolds](triangulated-three-manifold-motion.md).
It has no fixed points at any positive time. The closed set of pairs
$(t,x)$ such that $(x,G_t(x))\notin W$ is compact in $[0,1]\times X$.
Its projection to $[0,1]$ is closed and misses zero. Choose $0<a\le1$
with $[0,a]$ disjoint from the projection. Then $H_t=G_{at}$ has the
desired properties, since $at$ is positive for positive $t$ and
rescaling time preserves joint continuity for the maps and their
inverses. $\blacksquare$

For a compatible metric $d$ one may take
$W=\{(x,y):d(x,y)<\varepsilon\}$ for any $\varepsilon>0$.
In particular $H_1$ disproves the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).
