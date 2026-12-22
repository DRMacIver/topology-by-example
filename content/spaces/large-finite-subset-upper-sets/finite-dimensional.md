---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.not_finiteDimensional
---
## Proof

Let $n$ be a natural number. Choose distinct $i_0,\dots,i_{n+1}$ in $I$ and a partition of $G$ into sets $G_0,\dots,G_{n+1}$ with $\{i_k^-\}\in G_k$. The open sets $U_k=\bigcup_{x\in G_k}{\uparrow}(x,0)$ cover the space, and a point $(x,0)$ belongs to $U_k$ only if $x\in G_k$.

Let $V_k\subseteq U_k$ be open sets covering the space. The point $(\{i_k^-\},0)$ lies in no $U_m$ with $m\ne k$, so it lies in $V_k$. As $(\{i_k^-\},0)<(\varnothing,3)$, the point $(\varnothing,3)$ belongs to all $n+2$ sets $V_k$. So the covering dimension is not at most $n$. $\blacksquare$
