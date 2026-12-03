---
name: The closed plank quadrants
status: lean
lean: TopologyByExample.TychonoffCorkscrew.closedEmbedding_chart
order: 10
---
## Statement

For each integer $n$, the canonical map $q_n : P \to X$ sending $y \in P$ to $q(n, y)$ is a closed embedding.

## Proof

The map $q_n$ is the composition of the continuous inclusion $y \mapsto (n, y)$ of $P$ into $Z$ with the quotient map $q : Z \to X$, so $q_n$ is continuous. Because every identification in the quotient relation joins points from two distinct copies $P_m$ and $P_{m'}$, no two distinct points of $P_n$ are identified, so $q_n$ is injective.

It remains to show that $q_n(F)$ is closed in $X$ for every closed subset $F \subseteq P$. By definition of the quotient topology, this means checking that $q^{-1}(q_n(F))$ is closed in $Z$. On $P_n$ itself, $q^{-1}(q_n(F)) \cap P_n = \{n\} \times F$, which is closed in $P_n$. On the adjacent plank glued to $P_n$ along $H$ (namely $P_{n+1}$ if $n$ is even, or $P_{n-1}$ if $n$ is odd), the preimage is the copy of $F \cap H$, which is closed in $P$ since $H$ is closed. Similarly, on the adjacent plank glued to $P_n$ along $K$ (namely $P_{n-1}$ if $n$ is even, or $P_{n+1}$ if $n$ is odd), the preimage is the copy of $F \cap K$, which is closed in $P$ since $K$ is closed. On every other plank $P_m$ ($|m - n| \ge 2$), the preimage is empty, and it contains neither $a^-$ nor $a^+$; hence both ends have full tails ($\bigcup_{m \le n - 2} P_m$ and $\bigcup_{m \ge n + 2} P_m$) disjoint from $q^{-1}(q_n(F))$.

Therefore $q^{-1}(q_n(F))$ is closed in $Z$, so $q_n(F)$ is closed in $X$. Since $q_n$ is continuous, injective, and closed, it is a closed embedding. $\blacksquare$
