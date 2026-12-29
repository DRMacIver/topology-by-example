---
name: Advancing an arc with a radial source and sink in dimension three
kind: general
concerns: {properties: [locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cancellation.Three.forward_target
---
## Statement

Let $X$ be a metric space, $e\colon\mathbb R\times\mathbb R^2\to X$
an open embedding and $O$ an open neighbourhood of
$e([0,1]\times\{0\})$. There is an isotopy $T_t$ of $X$ starting
at the identity, supported in $O$ and fixing both ends of this arc
throughout. In the given coordinates $T_1$ carries the segment
$[0,1]\times\{0\}$ onto itself, moving every interior point
strictly to the right. Its formulas near the initial and terminal
points are respectively
$$
(s,y)\longmapsto(2s,2y),\qquad
(s,y)\longmapsto\left(\frac{1+s}{2},\frac y2\right).
$$

## Proof

Use the maximum norm. By compactness there is $0<R<1$ such that
the tube
$$
[-R,1+R]\times\{y:\|y\|\le R\}
$$
maps into $O$. Define
$$
a(s)=\max\left\{
 \min\left(2s,\frac{1+s}{2}\right),
 \min\left(s,\frac{s-R}{2}\right),
 \min(s,2s-1-R)
\right\}.
$$
This function is strictly increasing and agrees with the identity
outside $[-R,1+R]$. On $[0,1]$ the first term is largest. It
fixes the endpoints and exceeds $s$ in the interior. It also
strictly exceeds the other terms at both endpoints, so $a(s)=2s$
on a neighbourhood of zero and $a(s)=(1+s)/2$ on a neighbourhood
of one.

Choose a continuous function $\theta$ of $y$ with values in $[0,1]$,
equal to one on the half ball and zero for $\|y\|\ge R$. The maps
$$
A_t(s,y)=(s+t\theta(y)(a(s)-s),y)
$$
form an isotopy supported in the tube. Each horizontal line is
mapped increasingly onto itself. Joint continuity of the inverses
also follows by restricting the time-preserving map to the compact
product of the time interval with the tube.

In the transverse plane take the radial homeomorphism $k$ that
preserves rays and changes radius $u$ to
$$
\max\left(u,\min\left(2u,\frac{u+R}{2}\right)\right).
$$
It doubles radii up to $R/3$ and fixes those at least $R$.
As in [source and sink cancellation](three-dimensional-source-sink-cancellation.md),
taper the isotopy $k_t(y)=t k(y/t)$, $k_0=\mathrm{id}$,
along the axis about the initial point. This gives an isotopy
$L_t$ supported in the closed $R$-ball about that point, fixing
the axis throughout and ending with the formula $(s,2y)$ near
zero. Translate $L_t^{-1}$ to the terminal point to obtain $M_t$
with final formula $(s,y/2)$ there.

Each of these two supports misses the opposite endpoint. Hence
$A_1\circ M_1\circ L_1$ has the required end formulas. On the
axis it agrees with $a$. Extend the isotopy $A_t\circ M_t\circ L_t$
through the chart by the identity off the tube. $\blacksquare$
