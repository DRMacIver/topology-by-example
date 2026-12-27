---
name: 'Selecting an orbit from a sequence of closed sets'
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.exists_orbit_mem_of_cover
---
## Statement

Let $f:X\to X$ be continuous. Suppose $T_n$ are nonempty closed subsets of $X$,
$T_0$ is compact and $T_{n+1}\subseteq f(T_n)$ for every $n\geq 0$.
Then some $x$ satisfies $f^n(x)\in T_n$ for every $n\geq 0$.

## Proof

For any $k$, choose a point of $T_k$ and lift it backwards one step at a time,
always choosing its predecessor in the preceding set. This gives a point of
$$
S_k=\bigcap_{0\le j\le k}(f^j)^{-1}(T_j).
$$
The $S_k$ are nested nonempty closed subsets of $T_0$. Compactness gives
a point in their intersection. $\blacksquare$
