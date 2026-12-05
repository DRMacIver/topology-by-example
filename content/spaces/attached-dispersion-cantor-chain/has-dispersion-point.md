---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionCantorChain.hasDispersionPoint
---
## Proof

Because $A$ is [strongly connected](strongly-connected.md), it is connected. We show that $A \setminus \{p_0\}$ is totally disconnected, so $p_0$ is a dispersion point.

Let $S \subseteq A \setminus \{p_0\}$ be connected. The open sets $\{p_1\}$ and $V = r^{-1}(X \setminus \{p\})$ in $A$ are disjoint and cover $A \setminus \{p_0\}$ (since $X$ is [T₁](../dispersion-cantor-chain/t1.md), $\{p\}$ is closed in $X$, so $V$ is open). If $p_1 \in S$, connectedness of $S$ forces $S \subseteq \{p_1\}$, so $S$ has at most one point. Otherwise $S \subseteq V$, so $r(S)$ is a connected subset of $X \setminus \{p\}$. Because $p$ is a [dispersion point](../dispersion-cantor-chain/has-dispersion-point.md) of $X$, $r(S)$ has at most one point; since $r$ is injective on $A \setminus \{p_1\}$, $S$ has at most one point. Thus $p_0$ is a dispersion point of $A$. $\blacksquare$
