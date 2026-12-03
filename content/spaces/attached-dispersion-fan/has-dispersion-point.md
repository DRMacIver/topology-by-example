---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionFan.hasDispersionPoint
---
We show that $p_0$ is a dispersion point of $A$. The space $A$ has at least two points ($p_0 \ne p_1$). The base copy $K_0 \cong K$ is [connected](../knaster-kuratowski-fan/connected.md), and the two-point fibre $\{p_0, p_1\}$ is homeomorphic to the Sierpiński space $S$, hence connected. Because both subsets contain $p_0$, their union $A = K_0 \cup \{p_0, p_1\}$ is connected.

Removing $p_0$ splits $A \setminus \{p_0\}$ into two disjoint sets $K_0 \setminus \{p_0\}$ and $\{p_1\}$. Both are open in $A \setminus \{p_0\}$: $\{p_1\}$ is open in $A$, and since $K$ is [metrizable](../knaster-kuratowski-fan/metrizable.md) (hence T₁), $K \setminus \{p\}$ is open in $K$, so $r^{-1}(K \setminus \{p\}) = K_0 \setminus \{p_0\}$ is open in $A$. Every connected subset of $A \setminus \{p_0\}$ therefore lies entirely in $K_0 \setminus \{p_0\}$ or entirely in $\{p_1\}$. Since $K_0 \setminus \{p_0\} \cong K \setminus \{p\}$ is [totally disconnected](../knaster-kuratowski-fan/results/dispersion-point.md) and $\{p_1\}$ is a singleton, every connected subset of $A \setminus \{p_0\}$ has at most one point. Thus $A \setminus \{p_0\}$ is totally disconnected. $\blacksquare$
