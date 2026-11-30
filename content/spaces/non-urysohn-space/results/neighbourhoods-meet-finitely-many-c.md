---
name: Every point has a neighbourhood containing only finitely many points $c_n$
status: lean
lean: TopologyByExample.NonUrysohn.exists_mem_nhds_eventually_mid_notMem
order: 3
---
## Statement

Every point $p \in X$ has a neighbourhood $U$ such that $c_n \notin U$ for all but
finitely many $n$.

## Proof

For $p = a$ take $A_0$, and for $p = b$ take $B_0$; neither contains any $c_n$.
For $p = c_k$ take $C_{k,0}$, which contains no $c_n$ with $n \ne k$. For an
isolated point $p$ take $\{p\}$. $\blacksquare$
