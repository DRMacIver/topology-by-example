---
name: Constant real functions
order: 1
status: lean
lean: TopologyByExample.TwoEndedSpines.constant
---
## Statement

Every continuous real-valued function $f$ on the space satisfies
$f(q)=f(p_0)$ at every point $q$.

## Proof

The sequence $((x,n,k,0))_{k\in\mathbb N}$ converges to every
point of $L_{x,n}$ and to every point of $F_{x,n-1,0}$. Since
its image under $f$ has only one limit, $f$ is constant on
each layer and takes the same value on consecutive layers.

With $x$ fixed, the points $(x,n,0,0)$ converge to every point
of $P$ as $n\to+\infty$ and to $e_x$ as $n\to-\infty$. Hence
$f$ has the same value on the whole spine as on $P$, independently
of $x$. $\blacksquare$
