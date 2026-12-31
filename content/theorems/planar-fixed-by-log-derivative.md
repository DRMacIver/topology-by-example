---
name: 'A fixed point theorem with logarithmic derivative growth'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_derivative_log
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose $f$
is a real differentiable plane map on an open neighbourhood $U$ of
$K$ and $f(K)\subseteq K$.

Suppose $\|Df\|\le1$ on $K$ and for some $M>0$,
$$
 \|Df(z)\|\le 1+Mt(1+\log(1/t)),\qquad
 t=\operatorname{dist}(z,K),\quad z\in U\setminus K.
$$
Then $f$ has a fixed point in $K$.

## Proof

Shrink $U$ to lie within distance one of $K$. Use the
[logarithmic modulus](planar-logarithmic-modulus.md)
$\omega(t)=Mt(1+\log(1/t))$ for $0<t\le1$, with $\omega(0)=0$.
The bounds give $\|Df(z)\|\le1+\omega(\operatorname{dist}(z,K))$
throughout $U$. The
[Osgood derivative criterion](planar-fixed-by-osgood-derivative.md)
applies. $\blacksquare$
