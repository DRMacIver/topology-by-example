---
name: 'Every subset is a $G_\delta$'
order: 4
status: lean
lean: TopologyByExample.TransversalFans.Data.all_gdelta
---
## Statement

Every subset of a transversal fan is a countable intersection
of open sets.

## Proof

For a subset $Y$ let $V_k$ be the union of its node
singletons and all $U(x,k)$ with $p_x\in Y$. A tip outside
$Y$ misses all $V_k$. A node outside $Y$ at level $n$ misses
$V_{n+1}$. Thus $Y=\bigcap_k V_k$. $\blacksquare$
