---
name: Fresh points on connected Miller separators
kind: general
status: lean
lean: TopologyByExample.MillerPlane.exists_fresh_point_of_localCurves
---
## Statement

Let $K$ be the planar bucket-handle continuum in its polygonal arch
representation, with central band $C\times[-1,1]$, where $C$ is the ternary
Cantor set. Fix a plane set $\Delta$.

For each member of a countable family, choose $a<b$ outside $C$ with
$C\cap[a,b]\ne\varnothing$ and continuous functions $f<g$. Let its curve
consist of the two graphs over $[a,b]$ and the vertical segments joining
their endpoints. Suppose that the curve lies in
$\mathbb R\times(-1,1)$ and that each of

$$\{x\in C\cap[a,b]:(x,f(x))\in\Delta\},\qquad
  \{x\in C\cap[a,b]:(x,g(x))\in\Delta\}$$

is dense in $C\cap[a,b]$.

If $B$ is a closed connected plane set disjoint from $\Delta$ and $B\cap K$
separates $K$, then, for every countable set $D\subseteq K$, there is a
point of $B\cap K$ on none of the chosen curves and in none of the
composants $C(q)$ with $q\in D$.

## Proof

There are only countably many Cantor coordinates isolated on either side
within the Cantor set. Add one point from each corresponding vertical fibre
to $D$. Countably many composants do not cover $K$. Choose a remaining
composant. It is dense and connected, so it meets the separator at a point
$p$. Every composant meets the separator, so $B$ cannot be a singleton.
If $p$ lies outside the open central band, it already avoids all the
curves.

Otherwise the horizontal coordinate of $p$ is not one of the exceptional
coordinates. A [small subcontinuum](local-subcontinua-closed-connected.md)
$R$ of $B$ contains $p$, is nondegenerate, and lies in the open central
band. If $R$ is vertical, its height projection is a nondegenerate connected
real set and therefore uncountable. Each old curve removes at most two
heights. A remaining point lies in the same unoccupied composant as $p$.

If $R$ crosses vertical fibres, its horizontal projection contains an
interval from the coordinate of $p$ to another coordinate. The absence of
one-sided isolation provides a nonempty open Cantor window inside that
interval. For every old curve, the projection of its intersection with $B$
is nowhere dense in the Cantor set: its two graph preimages are closed and
miss their dense prescribed traces. The horizontal projection into the Cantor set of each occupied composant
intersected with the central band is meagre. Baire category leaves a coordinate in the
open window outside all these projections. A point of $R$ over that
coordinate has the required properties. $\blacksquare$
