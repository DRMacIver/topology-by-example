---
name: Bilateral approach to every graph point
status: lean
lean: TopologyByExample.OscillatoryGraph.bilateral_approach
order: 6
---
## Statement

For every $x\in\mathbb R$ there are sequences $u_n<x<v_n$ such that
$$u_n\to x,\qquad v_n\to x,\qquad g(u_n)\to g(x),\qquad g(v_n)\to g(x).$$

## Proof

At an irrational number $x$, [continuity of $g$](continuity-points.md) gives the
assertion for $u_n=x-1/(n+1)$ and $v_n=x+1/(n+1)$.

If $x=q_j$, take
$$u_n=q_j-\frac1{(n+1)\pi},\qquad v_n=q_j+\frac1{(n+1)\pi}.$$
The singular summand $s_j$ vanishes on both sequences. The remaining sum is
continuous at $q_j$, as shown in the [continuity-points proof](continuity-points.md),
so both sequences of graph heights converge to $g(q_j)$. $\blacksquare$
