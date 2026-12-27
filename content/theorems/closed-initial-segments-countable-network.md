---
name: Countable networks and closed initial segments
kind: general
concerns: {properties: [countable-network, countable]}
status: lean
lean: TopologyByExample.HasClosedInitialSegments.countable_inter_range_of_network
---
## Statement

Let $r:X\to L$ be an injection into a linearly ordered set.
Suppose $F\cap\{x:r(x)<a\}$ is closed for every proper closed
$F\subset X$ and every $a\in L$.

If $Y$ has a [countable network](../properties/countable-network.md)
and $p:Y\to X$ is continuous, then $F\cap p(Y)$ is countable
for each proper closed $F\subset X$.

## Proof

For each $x\in F\cap p(Y)$ choose a point $t_x\in p^{-1}(\{x\})$.
The inverse image of $F\cap\{z:r(z)<r(x)\}$ is closed and misses
$t_x$. Choose a member $N_x$ of the network containing $t_x$ and
disjoint from this inverse image. If $r(y)<r(x)$ then $t_y\notin N_x$,
so $N_y\ne N_x$. Thus $x\mapsto N_x$ is injective. $\blacksquare$
