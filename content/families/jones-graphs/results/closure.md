---
name: 'An obstruction to a graph closure'
order: 22
status: lean
lean: TopologyByExample.JonesGraph.Single.not_sealed
---
## Statement

Let $X$ be a Jones graph and let $e$ be a self-homeomorphism.
The closure of the graph of $e$ in $\mathbb R^2\times\mathbb R^2$
has no pair $(p,q)$ with $p\in X$ and $q\notin X$.

## Proof

If $(p_n,e(p_n))\to(p,q)$ with $p\in X$, then $p_n\to p$ in $X$.
Continuity gives $e(p_n)\to e(p)$ in the plane, so $q=e(p)\in X$. $\blacksquare$
