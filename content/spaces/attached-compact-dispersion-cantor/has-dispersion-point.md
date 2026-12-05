---
value: true
status: lean
lean: TopologyByExample.AttachedCompactDispersionCantor.hasDispersionPoint
---
## Proof

We show that $A$ is connected and that $A \setminus \{p_0\}$ is totally disconnected.

*Connectedness of $A$.* Both $K_0 = \iota(K)$ and the fibre $\{p_0, p_1\}$ (the continuous image of the connected Sierpiński space $S$ under $i \mapsto (p, i)$) are connected subsets of $A$ sharing the point $p_0$, and their union is $A$. Hence $A$ is connected.

*Total disconnectedness of $A \setminus \{p_0\}$.* Let $C \subseteq A \setminus \{p_0\}$ be connected. Because $K$ is [T₁](../compact-dispersion-cantor/t1.md), the set $V = r^{-1}(K \setminus \{p\})$ is open in $A$, disjoint from the open singleton $\{p_1\}$, and satisfies $C \subseteq \{p_1\} \cup V$. If $p_1 \in C$, connectedness of $C$ forces $C = \{p_1\}$. Otherwise $C \subseteq V$, so $r(C)$ is a connected subset of $K \setminus \{p\}$; since $p$ is a [dispersion point of $K$](../compact-dispersion-cantor/has-dispersion-point.md), $r(C)$ has at most one point. Because $r$ is injective on $V \subseteq K_0$, the set $C$ has at most one point. Therefore $p_0$ is a dispersion point of $A$. $\blacksquare$
