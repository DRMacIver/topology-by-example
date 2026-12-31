---
name: 'A fixed-point-free map must exceed every quadratic error bound'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.quadratic_expansion
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose
$f:K\to K$ is continuous without fixed points. For every $M>0$
there is $\varepsilon>0$ such that for all $0<r\le\varepsilon$
there are $x,y\in K$ with
$$
 |x-y|<r,\qquad |f(x)-f(y)|>|x-y|+Mr^2.
$$

## Proof

Let $A(r)$ be the area of the open $r$-neighbourhood of $K$
outside $K$. The [area and expansion estimate](planar-excess-product.md)
gives $c>0$ such that for all sufficiently small $r>0$ there is
a pair at distance below $r$ with
$$
 A(r)\bigl(|f(x)-f(y)|-|x-y|\bigr)>cr^2.
$$
Since $K$ is compact, these collar areas tend to zero by continuity
of area from above. Once $A(r)<c/M$ the pair has the stated
expansion. $\blacksquare$
