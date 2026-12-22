---
value: true
status: lean
lean: TopologyByExample.DescendingTree.finiteDimensional
---
## Proof

Let $W_1,\dots,W_n$ be open sets covering $X$. For each finite set $s$ choose $c(s)$ with $v_s\in W_{c(s)}$. Then $U_s\subseteq W_{c(s)}$. Let $V_i$ be the union of the sets $U_s$ with $c(s)=i$. These sets are open, $V_i\subseteq W_i$, and they cover $X$. A point of $X$ lies in at most two of the sets $U_s$, so it lies in at most two of the sets $V_i$. The covering dimension is therefore at most $1$. $\blacksquare$
