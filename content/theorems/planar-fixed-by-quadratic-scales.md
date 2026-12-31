---
name: 'A quadratic error at arbitrarily small scales suffices for a fixed point'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_quadratic_scales
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let
$f:K\to K$ be a map. Suppose there is a constant $M>0$ and there
are arbitrarily small radii $r>0$ for which
$$
 |x-y|<r\quad\Longrightarrow\quad
 |f(x)-f(y)|\le |x-y|+Mr^2\qquad(x,y\in K).
$$
Then $f$ has a fixed point.

## Proof

Given $\varepsilon>0$, choose such an $r\le\min(\varepsilon/2,1/M)$.
Pairs at distance below $r$ have images at distance strictly less
than $r+Mr^2\le2r\le\varepsilon$. Thus $f$ is continuous. If $f$
had no fixed point, [quadratic expansion](planar-quadratic-expansion.md)
would contradict the hypothesis for every sufficiently small
choice of $r$. $\blacksquare$
