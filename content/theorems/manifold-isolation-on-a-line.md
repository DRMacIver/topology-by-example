---
name: Small perturbations isolating fixed points on a coordinate line
kind: general
concerns: {properties: [compact, totally-disconnected, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.LocalIsolation.perturb_high
---
## Statement

Let $X$ be a [compact](../properties/compact.md) metric space,
$h$ a homeomorphism of $X$ and $e\colon E\to X$ an open embedding,
where $E=\mathbb R^m\times\mathbb R$ and $m\ge2$. Suppose that

* $\operatorname{Fix}(h)$ is [totally disconnected](../properties/totally-disconnected.md)
  and contained in $e(\{0\}\times\mathbb R)$,
* for every fixed point $x$ and every neighbourhood $U$ of $x$,
  some homeomorphism of $X$ fixing $X\setminus U$ pointwise
  agrees with $h$ near $x$.

For every $\varepsilon>0$ there are isotopies $P_t,Q_t$ from the
identity moving each point by less than $\varepsilon$ at every
time, such that $g=Q_1 h P_1$ has only finitely many fixed points.
All lie in the image of $e$. At each fixed point $e(z)$ there is
a linear map $A$ on $E$ such that
$$
 g(e(y))=e(z+A(y-z))
$$
for $y$ near $z$. Both isotopies and their inverses are jointly
continuous in time and point.

## Proof

*Choosing cubes.* In the maximum norm, cover the compact set
$K=e^{-1}(\operatorname{Fix}(h))$ by finitely many open cubes
of radius $r$ centred on the axis, with pairwise disjoint interiors
and no point of $K$ on their boundaries. Indeed the heights in $K$
form a closed set with empty interior, so by Baire's theorem some
translate of $2r\mathbb Z$ misses them. Use the midpoints between
consecutive grid heights as centres and keep the cubes meeting $K$.
Choose $r$ so small that each closed cube has image under $e$ of
diameter less than $\varepsilon$ and image under $he$ contained in
$e(E)$. Both requirements hold uniformly by compactness of $K$.

*One cube.* Translate and rescale to make the cube $B_R$ about
zero, with $R>1$ and all its fixed coordinates in $B_1$. This is
possible since the boundary misses $K$. Use a fixed point in the
cube and the [chart extension theorem](manifold-chart-germ-extension.md)
to obtain a compactly supported homeomorphism $H$ of $E$ representing
$h$ on $\overline B_R$.

Use the coordinate changes from the
[concentration of returns](manifold-fixed-cylinder.md). Here is
the local construction of $W$ so that, for $J=WHW^{-1}$, whenever
$z,J(z)\in\overline B_1$ both have horizontal norm below $1/100$
and height below $-99/100$. We detail how to keep the support of
$W$ compactly inside $B_R$.

1. At the upper pole of $\overline B_1$ make the two adjacent
   orbit points miss the axis by a small coordinate change in
   $B_R$ leaving the fixed set untouched. Expand horizontal radii
   so that both neighbours leave $\overline B_1$, fixing every
   horizontal radius at least $s$ for some $1<s<R$. The expansion
   preserves $\overline B_s$ and has bounded displacement. Use
   [radial compactification](radial-compactification.md) with
   inner radius $s$ and outer radius strictly between $s$ and $R$.
   This preserves the expansion on $\overline B_s$, keeps the
   exterior in the exterior and fixes the axis.
2. The independent changes of height and horizontal radius which
   push the overlap towards the sides and bottom preserve the
   closed unit cube and have bounded displacement. Compactify
   them with inner radius one. In the normalised shear, replace
   the coefficient $300$ by a continuous function of the norm
   equal to $300$ up to radius one and zero from radius $s$
   onwards. Normalisation preserves the norm, so the inverse uses
   the opposite coefficient at the same norm.

All fixed points of $J$ in $\overline B_R$ remain in $B_1$.
Send heights in $[-1,1]$ linearly to $[0,1]$. The base has a
positive displacement gap by compactness. Apply the
[cylinder comparison](cylinder-fixed-point-sweep.md) and undo
this last affine change. We get $A$ fixing the exterior of the
closed unit cube and $B$ of arbitrarily small displacement such
that $BJA$ has finitely many fixed points there, with affine
germs.

*Cutting off the correction.* Let $d>0$ bound the displacement
of $J$ from below on $1\le\|z\|\le R$. Take the displacement of
$B$ below $\eta$ with $2\eta<d$ and $1+3\eta<R$. Compactify $B$
with inner radius $1+3\eta$ and outer radius strictly less than
$R$, obtaining $C$ with displacement at most $2\eta$. No point
of the shell with norm greater than one can be fixed by $CJA$.
If $CJA(z)=z$ and $\|z\|\le1$, then
$$
 \|JA(z)\|\le1+2\eta,\qquad \|BJA(z)\|<1+3\eta.
$$
Thus $C$ agrees with $B$ near $JA(z)$, and all the surviving
fixed points have affine germs.

*Assembly.* In the original coordinates of this cube we have
$CJA=(CW)H(W^{-1}A)$. Both changes around $H$ have compact
support inside $B_R$. Shrinking their supports to the centre
by conjugation with dilations gives isotopies from the identity,
which extend to $X$ through the chart. Translation and rescaling
preserve the affine form of the germs.

Combine the changes on each side over the disjoint open cubes.
At a fixed point inside a cube the input to the final change is
also inside that cube, since the change preserves it. This holds
on a neighbourhood by continuity, so the calculation there is
unaffected by the other cubes. Outside their union both changes
fix every point, hence the fixed points there are unchanged by
injectivity. There were none. Each point stays within its cube
throughout either isotopy, giving the displacement bounds.
$\blacksquare$
