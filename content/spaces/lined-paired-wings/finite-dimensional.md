---
value: true
status: lean
lean: TopologyByExample.LinedWings.finiteDimensional
---
## Proof

We show that the covering dimension is at most two. Let $V_1,\dots,V_k$ be an open cover of $X$. For each index $a$ let $L_a=\bigcup_{n\in\mathbb Z}U_{a,n}$. Since the cover is finite, some $V_j$ contains $\ell_{a,n}$ for infinitely many negative $n$. It contains $U_{a,n}$ for these $n$, and so $L_a\subseteq V_j$. Similarly, a set $V_j$ containing $e_i$ contains $N(e_i)$. The open sets $L_0$, $L_1$ and $N(e_i)$ for $i\in \mathbb R$ cover $X$. The sets $N(e_i)$ are pairwise disjoint, so each point belongs to at most three sets of this cover. Choose for each of its members one $V_j$ containing it, and let $V_j'$ be the union of the members for which $V_j$ was chosen. The sets $V_j'\subseteq V_j$ are open and cover $X$, and each point belongs to at most three of them. $\blacksquare$
