---
name: 'Fixed points for maps that expand nearby distances by a quadratic error'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_quadratic
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Suppose
$f:K\to K$ satisfies
$$
 |f(x)-f(y)|\le |x-y|+M|x-y|^2
$$
for some $M\ge0$ and all $x,y\in K$ with $|x-y|<d$, where $d>0$.
Then $f$ has a fixed point.

## Proof

For $0<r\le d$, pairs at distance below $r$ have excess image
distance bounded by $(M+1)r^2$. The
[quadratic scale criterion](planar-fixed-by-quadratic-scales.md)
applies. $\blacksquare$
