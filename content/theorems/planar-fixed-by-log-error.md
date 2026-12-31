---
name: 'A fixed point theorem with logarithmic enlargement of quadratic error'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_log_error
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$. Suppose there are $M,\varepsilon>0$ such that
for all $x,y\in K$ with $0<d=|x-y|<\varepsilon$,
$$
 |f(x)-f(y)|\le d+Md^2(1+\log(1/d)).
$$
Then $f$ has a fixed point.

## Proof

Reduce $\varepsilon$ to at most one. With
$\omega(t)=Mt(1+\log(1/t))$, the hypothesis becomes
$|f(x)-f(y)|\le(1+\omega(d))d$. This
[logarithmic modulus](planar-logarithmic-modulus.md)
satisfies the [Osgood criterion](planar-fixed-by-osgood.md).
$\blacksquare$
