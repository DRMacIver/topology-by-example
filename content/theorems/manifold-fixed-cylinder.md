---
name: Concentrating the returns of a chart cylinder near its base
kind: general
concerns: {properties: [compact, connected, locally-n-euclidean, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.FixedPointIndex.Sweep.initial
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) metric space. Suppose that
for a fixed $m\ge3$ every point is the image of zero under an open
embedding of $E=\mathbb R^m\times\mathbb R$, called a chart. Use
the maximum norm and put
$$
D=[-1,1]^m\times[0,1],\qquad
U=\{(u,r)\in D:\|u\|<1/100,\ r<1/100\}.
$$

There are an isotopy $J_t$ of $X$ from the identity, a chart $e$ and
a compactly supported homeomorphism $H$ of $E$ such that
$$
\operatorname{Fix}(J_1)\subseteq e(\operatorname{int}D),\qquad
J_1(e(z))=e(H(z))\quad(z\in D).
$$
If $z,H(z)\in D$ then both belong to $U$. Moreover, there is a
$\delta>0$ such that $H(x,0)=(y,0)$ with $\|x\|\le1$ implies
$\|x-y\|>\delta$. Each $J_t$ is a homeomorphism, and $J_t(x)$ and
$J_t^{-1}(x)$ are continuous in $(t,x)$.

## Proof

Begin with a [coordinate model](manifold-fixed-chart-extension.md)
on the closed unit cube of $E$, with all fixed points on its open
vertical diameter. We change coordinates, conjugating the model
and changing the chart accordingly.

Choose $0<r<1$ strictly larger than all the fixed point radii
in the cube. The point $p=(0,r)$ has a small open ball about it
inside the cube disjoint from its image. Choose $u$ very near $p$
such that both $H(u)$ and $H^{-1}(u)$ have nonzero horizontal
coordinate. Each condition is open and dense. Carry $u$ to $p$
by a translation cut off in the ball. For example add $p-u$
times a Lipschitz bump equal to one near $p$, choosing $u$ so
close that the perturbation has Lipschitz constant less than one.
This leaves $H(u)$, $H^{-1}(u)$ and all fixed points unchanged.

Next expand horizontal radii, taking some positive radius less
than $r$ and both of the above horizontal norms to $r$. Use an
increasing piecewise linear homeomorphism of radii fixing zero
and every radius at least one. In these coordinates the image
and inverse image of $p$ both lie outside the closed $r$-cube.
Restrict to that cube and rescale it to unit size. This keeps
all fixed points in the interior.

Write $C$ for the new closed unit cube. The compact set
$C\cap(H(C)\cup H^{-1}(C))$ misses $(0,1)$. Choose $0<b<1$
so that the closed $b$-ball about this point misses the set.
Change horizontal radius $b$ to $99/100$ and height $1-b$ to
$-99/100$ by independent increasing piecewise linear changes
preserving the cube. Every point in the set now has horizontal
norm greater than $99/100$ or height less than $-99/100$.

Apply the shear $(u,r)\mapsto(u,r-300\|u\|)$, rescaling its
output along each ray to restore the original norm and fixing
zero. Positive homogeneity gives an inverse by the same
construction with the inverse shear. On the indicated set the
new height before rescaling is negative with absolute value
greater than $100\|u\|$. Thus after rescaling the horizontal
norm is less than $1/100$ and the height is below $-99/100$.
Finally send the height interval $[-1,1]$ linearly to $[0,1]$.
This gives the two inclusions in $U$. On the compact base
$H$ has no fixed point, so its displacement there has a
positive lower bound. $\blacksquare$
