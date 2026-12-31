---
name: 'An Osgood bound on the derivative near an invariant plane continuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_derivative_osgood
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $f$
is a real differentiable plane map on an open neighbourhood $U$ of
$K$ and $f(K)\subseteq K$.

Let $\omega:[0,\infty)\to\mathbb R$ be nondecreasing on $[0,1]$
and positive on $(0,1]$, with
$$
 \int_0^1 \frac{dt}{\omega(t)}=\infty.
$$
If
$$
 \|Df(z)\|\le1+\omega(\operatorname{dist}(z,K))
 \qquad(z\in U),
$$
then $f$ has a fixed point in $K$.

## Proof

By compactness some open $\varepsilon$-neighbourhood of $K$ lies
in $U$, where $0<\varepsilon\le1$. For $x,y\in K$ with
$0<d=|x-y|<\varepsilon$, the closed ball about $x$ of radius $d$
lies in $U$. Throughout this ball the derivative has operator
norm at most $1+\omega(d)$ since the distance to $K$ is at most
$d$. The mean value inequality on the ball gives
$$
 |f(x)-f(y)|\le(1+\omega(d))d.
$$
Apply the [Osgood criterion](planar-fixed-by-osgood.md) to the
restriction of $f$ to $K$. $\blacksquare$
