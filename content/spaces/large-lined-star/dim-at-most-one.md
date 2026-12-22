---
value: true
status: lean
lean: TopologyByExample.LinedStar.dimAtMostOne
---
## Proof

Let $V_1,\dots,V_k$ be an open cover of $X$. For each index $a$ let $L_a=\bigcup_{n\in\mathbb Z}U_{a,n}$. Since the cover is finite, some $V_j$ contains $\ell_{a,n}$ for infinitely many negative $n$. It contains $U_{a,n}$ for these $n$, and so $L_a\subseteq V_j$. The open sets $L_a$ cover $X$. The point $p_r$ belongs only to $L_*$ and $L_r$, and each other point belongs to exactly one of these sets. Choose for each $a$ one $V_j$ containing $L_a$, and let $V_j'$ be the union of the sets $L_a$ for which $V_j$ was chosen. The sets $V_j'\subseteq V_j$ are open and cover $X$, and each point belongs to at most two of them. $\blacksquare$
