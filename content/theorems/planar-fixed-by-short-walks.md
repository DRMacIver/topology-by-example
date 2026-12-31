---
name: 'A fixed point criterion on intersection graphs of open covers'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_of_short_walks
---
## Statement

Let $K$ be a nonempty plane [continuum](../properties/continuum-space.md)
with [connected](../properties/connected.md) complement and let $f:K\to K$ be continuous.

Suppose that for every $\varepsilon>0$ there are $t>0$, an
integer $N\ge0$ and a cover $(U_i)$ of $K$ by connected open
subsets of the plane with samples $s_i\in K\cap U_i$ such that

- $(N+1)t\le\varepsilon$,
- $|u-v|<t$ for every $i$ and all $u,v\in U_i$,
- whenever $U_i\cap U_j\ne\varnothing$, there is a
  [walk](planar-long-walks.md) from $f(s_i)$ to $f(s_j)$
  through at most $N+1$ sets.

Then $f$ has a fixed point.

## Proof

Suppose there is no fixed point. Take $\varepsilon=R$ from the
[displacement estimate](planar-displacement-scale.md), so
$t\le R\le a/16$. Set every $d_i=t$ in the
[lower bound on walks](planar-long-walks.md). The overlapping pair
there requires a walk of total weight greater than $a/2$. The
assumed walk has weight at most $(N+1)t\le a/16$, a contradiction.
$\blacksquare$
