---
value: false
status: lean
lean: TopologyByExample.MysiorPlane.not_para
---
Cover the plane by all open sets meeting the axis in at most one point. Suppose there is a locally countable open refinement. For each $a\in\mathbb R$ choose a member $W_a$ containing $(a,0)$ and choose $r_a>0$ with $U_{r_a}(a)\subseteq W_a$. These members are distinct. For each $x$ choose $e_x>0$ so that $U_{e_x}(x+1)$ meets only countably many $W_a$.

For each positive integer $n$, put $S_n=\{x:e_x>1/n\}$. Choose a countable $D_n\subseteq S_n$ meeting every interval $[a,a+\delta)$ with $a\in S_n$ and $\delta>0$. Indeed, take a countable dense subset of $S_n$ in the usual topology and add the points isolated from the right. There are only countably many of the latter since each has a nonempty open interval immediately to its right missing $S_n$, and these intervals are disjoint.

Choose $a$ outside all $D_n$ such that $W_a$ misses $U_{e_x}(x+1)$ for every $x$ in their union. This excludes only countably many choices. Take $n$ with $a\in S_n$ and $x\in D_n$ with $0<x-a<\min\{r_a,1/n\}$. Then $(x+1,x-a)$ lies both on the upper slanted segment of $U_{r_a}(a)$ and on the vertical segment of $U_{e_x}(x+1)$, a contradiction. $\blacksquare$
