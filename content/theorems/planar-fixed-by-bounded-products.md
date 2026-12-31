---
name: 'Orbitwise bounds on products of dilation factors force a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_bounded_products
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$.
Suppose that for some $\delta>0$ and some function $L:K\to[0,\infty)$,
$$
 |f(x)-f(y)|\le L(x)|x-y|\qquad(|x-y|<\delta).
$$
If for each $x\in K$ the products
$\prod_{i=0}^{n-1}L(f^i(x))$ are bounded as $n$ varies, then $f$
has a fixed point. The bound may depend on $x$, and individual
factors may exceed one.

## Proof

For fixed $x$ the displayed inequality gives continuity at $x$.
In the absence of a fixed point, the
[unbounded products theorem](planar-unbounded-products.md) applies
to this $L$ and $\delta$ and contradicts the assumed bound on one
of the orbits. $\blacksquare$
