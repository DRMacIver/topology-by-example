---
value: true
status: lean
lean: TopologyByExample.AttachedDispersionFan.sigmaConnected
---
Let $(F_n)_{n \in \mathbb{N}}$ be a pairwise disjoint sequence of closed sets covering $A$. Pulling back along the continuous embedding $\iota : K \to A$, $\iota(x) = (x, 0)$, yields a pairwise disjoint sequence of closed sets covering the Knaster–Kuratowski fan $K$. Since $K$ is [σ-connected](../knaster-kuratowski-fan/sigma-connected.md), the entire base copy $K_0 = \iota(K)$ lies in a single piece $F_k$. Suppose the attached point $p_1$ lies in $F_m$ with $m \neq k$. Then $A \setminus F_m$ is an open neighbourhood of $p_0 \in F_k$ missing $p_1$, although every open neighbourhood of $p_0$ contains $p_1$. Thus $p_1 \in F_k$ as well, so $F_k = A$. $\blacksquare$
