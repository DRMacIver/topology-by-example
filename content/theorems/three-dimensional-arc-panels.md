---
name: Factoring an ambient isotopy of an arc into planar moves in dimension three
kind: general
concerns: {properties: [t2, locally-n-euclidean]}
status: lean
lean: TopologyByExample.FixedPointIndex.Panel.factor_relative
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md). Call an open embedding
$\mathbb R^3\to X$ a *chart*. An *isotopy* $G_t$ starts at the
identity of $X$ and consists of homeomorphisms, with $G_t(x)$ and
$G_t^{-1}(x)$ continuous in $(t,x)$ for $0\le t\le1$.

A *panel move* on a parametrised arc $\beta:[0,1]\to X$ replaces
one subarc by another. For some $0<a<b<1$, chart $f$ and continuous
functions $l\le r$ on $[a,b]$, the two arcs on that interval are
$$
 s\longmapsto f(s,0,l(s)),\qquad
 s\longmapsto f(s,0,r(s)).
$$
The heights agree at $a,b$ and differ everywhere between. The
complementary subarcs stay unchanged and miss every segment
$f(\{s\}\times\{0\}\times[l(s),r(s)])$ for $a<s<b$. The union
of these segments together with the two endpoints is the *panel*.

Suppose $\beta(s)=e(s,0,0)$ for a chart $e$. Let $G_t$ be an
isotopy fixing an open neighbourhood $W$ of the two endpoints
pointwise. Let $O$ be open in $X$ and suppose $G_t(\beta(s))\in O$
at every time whenever $\beta(s)\notin W$. A finite sequence of
panel moves, each with its panel contained in $O$, takes $\beta$
to $G_1\circ\beta$ with the given parametrisation.

## Proof

Write $\beta_t=G_t\circ\beta$ and $V=\beta^{-1}(W)$. We first
compare $\beta_t$ and $\beta_u$ for $u$ near a given $t$.

*Choosing intervals.* Cover the compact set
$[0,1]\setminus\beta_t^{-1}(O)$ together with the endpoints by
finitely many relatively open intervals with closures in $V$.
Their complement in $[0,1]$ consists of finitely many disjoint
closed intervals. The endpoints of each lie in $V$, so isolated
points require no changes. Each nondegenerate interval $[a,b]$
lies inside $(0,1)$ and $\beta_t([a,b])\subseteq O$. The whole
motion is stationary off these intervals.

*Comparing charts.* Fix one such $[a,b]$. Let $\rho=\pi/8$,
$A(x)=(x,0,0)$ and take the radius $R$ given by the
[extension along an axis](three-dimensional-axis-extension.md).
Choose an increasing affine bijection $m$ of the real line carrying
$[-\rho,\rho]$ onto $[a,b]$. Since $a,b\in V$, there is a
$d\in(0,\rho)$ such that $m(x)\in V$ for $d\le |x|\le \rho$.
Write
$$
 E_u(x,y,z)=G_u(e(m(x),\lambda y,\lambda z)).
$$
For sufficiently small $\lambda>0$, $E_t$ takes the closed cube
of radius $\rho$ into $O$. Also $e(m(x),\lambda y,\lambda z)$ lies
in $W$ throughout the slabs $d\le |x|\le \rho$ in the closed cube
of radius $R$. Both assertions hold at $\lambda=0$ and persist by
compactness. Thus $E_u=E_t$ on the slabs.

Fix $d<c<\rho$. For $u$ sufficiently near $t$, the map
$E_t^{-1}E_u$ is defined on the closed cube of radius $R$
and uniformly within the required $\delta$ of the identity,
by joint continuity and compactness. Apply the extension theorem.
There is a homeomorphism $H$ of $\mathbb R^3$ fixing every point
of norm at least $c$ and satisfying
$$
 E_t(H(A(x)))=E_u(A(x))\quad(|x|\le\rho).
$$

*Two moves.* Take the piecewise linear function $P$ on
$[-\rho,\rho]$ equal to $c$ on $[-c,c]$ and decreasing linearly
to zero at either end. First move from the axis to the graph
$(x,0,P(x))$ in the chart $E_t$. The graph is fixed by $H$
since all its points have norm at least $c$. Move from that same
graph to the axis in the chart $E_t H$. The result is exactly
$\beta_u$ on $[a,b]$. Use first coordinate $x=m^{-1}(s)$ in
both charts and reverse the last coordinate in the second to
write both moves with increasing height. Both panels lie in $O$
since $H$ preserves the closed cube of radius $\rho$. Except
at the endpoints they lie in the $E_t$-image of its interior.

This open cube misses the complementary subarcs at time $t$ by
their first coordinates. The compact set of parameters outside
$(a,b)\cup V$ has image disjoint even from the closed cube at
time $t$. This persists for $u$ sufficiently near $t$ since the
closed cube has compact, hence closed, image. Parameters in $V$
are stationary. Thus the two moves are valid even when other
intervals have already been changed.

*All times.* Intersect the finitely many neighbourhoods of $t$
and apply the two moves successively on the different intervals.
If no nondegenerate interval occurs, the arcs already agree.
Every move can be reversed by negating the last coordinate.
Consequently each equivalence class of times under finite chains
of panel moves is open, as is its complement. Connectedness of
$[0,1]$ gives the assertion. $\blacksquare$
