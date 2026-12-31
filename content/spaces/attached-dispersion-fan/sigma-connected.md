---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionFan.sigmaConnected
---
Let $(F_n)_{n \in \mathbb{N}}$ be a pairwise disjoint sequence of closed sets covering $A$. Pulling back along the continuous embedding $\iota : K \to A$, $\iota(x) = (x, 0)$, yields a pairwise disjoint sequence of closed sets covering the Knaster–Kuratowski fan $K$. Since $K$ is [σ-connected](../knaster-kuratowski-fan/sigma-connected.md), the entire base copy $K_0 = \iota(K)$ lies in a single piece $F_k$. Because every open neighbourhood of $p_0$ contains $p_1$ and $F_m$ is closed, the attached point $p_1$ cannot lie in any other piece $F_m$ ($m \neq k$), since $A \setminus F_m$ would be an open neighbourhood of $p_0$ missing $p_1$. Thus $p_1 \in F_k$ as well, so $F_k = A$. $\blacksquare$
