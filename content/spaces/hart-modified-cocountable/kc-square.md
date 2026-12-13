---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.hartModifiedCocountable_kcSquare
---
## Proof

Let $K \subseteq X \times X$ be compact. Its projections $K_1, K_2 \subseteq X$ are compact, hence countable (every compact subset of $X$ is countable because the cocountable sets on the left summand have no infinite compact subsets). For any point $(x, y) \notin K$, if $x$ lies in the left summand $\mathbb{R}$, then $U = (\mathbb{N}^* \cup (K_1 \setminus \{x\}))^c$ is an open neighbourhood of $x$ meeting $K_1$ only at $x$, and the vertical slice $K_x = \{b : (x, b) \in K\}$ is compact in $X$, hence closed in $X$ (as $X$ is KC), so $U \times K_x^c$ is an open neighbourhood of $(x, y)$ disjoint from $K$. The symmetric argument handles $y \in \mathbb{R}$. Finally, if both $x, y \in \mathbb{N}^*$, then $K \cap (\mathbb{N}^* \times \mathbb{N}^*)$ is compact in the Hausdorff space $\mathbb{N}^* \times \mathbb{N}^*$, hence closed there, giving open neighbourhoods $U_0, V_0 \subseteq \mathbb{N}^*$ of $x, y$ whose product misses $K$; extending them by $(\mathbb{R} \setminus K_1)$ and $(\mathbb{R} \setminus K_2)$ yields open neighbourhoods in $X$ whose product misses $K$. Thus $K$ is closed in $X \times X$. $\blacksquare$
