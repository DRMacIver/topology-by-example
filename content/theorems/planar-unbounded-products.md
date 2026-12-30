---
name: 'Unbounded products of local expansion bounds along one orbit'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.unbounded_products
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let
$f:K\to K$ be continuous without fixed points. There is an $a>0$ with the following
property.

Let $\delta>0$ and $L:K\to[0,\infty)$. Suppose
$$
 |f(x)-f(y)|\le L(x)|x-y|
$$
whenever $x,y\in K$ have $|x-y|<\delta$ and neither open $a$-ball
about an image contains a connected subset of $K$ joining the two
images. Then for some $x\in K$ the products
$$
 P_n(x)=\prod_{i=0}^{n-1}L(f^i(x))
$$
are unbounded as $n$ varies.

## Proof

Take $a,R$ from the [variable-radius obstruction](planar-variable-expansion.md).
Suppose $G(x)=\sup_{n\ge0}P_n(x)$ is finite for every $x$. The empty
product gives $G(x)\ge1$, and removing the first factor gives
$$
 L(x)G(f(x))\le G(x).
$$
Put $c=\min(R,\delta/2)$ and $r(x)=c/G(x)$. Then $0<r(x)\le c$
and $L(x)r(x)\le r(f(x))$. These radii are admissible even when
the suprema are unbounded over $K$.

Take $x,y$ furnished by the obstruction. In particular
$|x-y|<r(x)+r(y)\le\delta$. The hypothesis applies in both orders.
With $b=\min(L(x),L(y))$ it gives
$$
 |f(x)-f(y)|\le b|x-y|.
$$
The images have positive distance since their discs are disjoint,
so $b>0$. Hence
$$
 |f(x)-f(y)|<b(r(x)+r(y))
             \le r(f(x))+r(f(y)),
$$
contradicting disjointness. $\blacksquare$
