---
name: 'Fixed points from a power bound on expansion and a collar area estimate'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_power_error
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement. Let
$f:K\to K$ satisfy
$$
 |f(x)-f(y)|\le |x-y|+M|x-y|^p\qquad(|x-y|<d)
$$
for some $p\ge1$, $M\ge0$ and $d>0$. Let $A(r)$ be the area of
the open $r$-neighbourhood of $K$ outside $K$.

If for every $b>0$ there are arbitrarily small $r>0$ such that
$A(r)\le br^{2-p}$, then $f$ has a fixed point.

## Proof

The distance estimate gives a Lipschitz bound of $1+M$ on pairs
at distance below $\min(1,d)$, so $f$ is continuous. Suppose it has
no fixed point. Take $c,\varepsilon>0$ from the
[area and expansion estimate](planar-excess-product.md). Choose
$r\le\min(\varepsilon,d)$ as in the hypothesis with $b=c/(M+1)$.
For every $x,y\in K$ at distance below $r$,
$$
 A(r)\bigl(|f(x)-f(y)|-|x-y|\bigr)
 \le br^{2-p}(M+1)r^p=cr^2.
$$
This contradicts the estimate. $\blacksquare$
