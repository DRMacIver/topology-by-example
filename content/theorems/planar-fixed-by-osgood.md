---
name: 'The Osgood condition on relative expansion gives a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_osgood
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let $f:K\to K$,
and let $\omega:(0,1]\to(0,\infty)$ be nondecreasing. Suppose
$\omega$ satisfies the Osgood condition
$$
 \int_0^1 \frac{dt}{\omega(t)}=\infty.
$$
If some $0<\varepsilon\le1$ satisfies
$$
 0<|x-y|<\varepsilon\quad\Longrightarrow\quad
 |f(x)-f(y)|\le (1+\omega(|x-y|))|x-y|
 \qquad(x,y\in K),
$$
then $f$ has a fixed point.

## Proof

The function $E(t)=t\omega(t)$ is positive and nondecreasing on
$(0,1]$. Since $t/E(t)=1/\omega(t)$, the
[integral criterion](planar-fixed-by-error-integral.md)
applies directly. $\blacksquare$
