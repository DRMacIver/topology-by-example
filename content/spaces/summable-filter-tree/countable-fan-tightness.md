---
value: true
status: lean
lean: TopologyByExample.FilterTree.fanTightness_summable
---
Let $s\in\overline{A_i}$ for all $i\in\mathbb N$. If $s\in A_i$ for some $i$, choose $B_i=\{s\}$ and the other sets empty. Suppose that $s\notin A_i$ for all $i$. Then $M_s(A_i)\notin I$, that is, $\sum_{n\in M_s(A_i)}\frac1{n+1}=\infty$. So we can choose recursively pairwise disjoint finite sets $E_i\subseteq M_s(A_i)$ with $\sum_{n\in E_i}\frac1{n+1}\ge1$. For each $n\in E_i$ choose a point of $A_i\cap\operatorname{cone}(s\frown n)$, and let $B_i\subseteq A_i$ be the finite set of these points.

Let $B=\bigcup_iB_i$. Then $\bigcup_iE_i\subseteq M_s(B)$, so $\sum_{n\in M_s(B)}\frac1{n+1}=\infty$. Hence $M_s(B)\notin I$ and $s\in\overline B$. $\blacksquare$
