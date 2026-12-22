---
value: false
status: lean
lean: TopologyByExample.OrdinalChainStar.not_finiteDimensional
---
## Proof

Let $n\in\mathbb N$. Partition the ordinals $\alpha<\omega_1$ into $n+2$ nonempty classes $A_0,\dots,A_{n+1}$, and let $W_i=\bigcup_{\alpha\in A_i}U_\alpha$. Let $(V_i)$ be an open shrinking of the cover $(W_i)$ which covers the space. For each $i$ choose $\alpha\in A_i$. The point $(\alpha,0)$ lies in $W_j$ only for $j=i$, so it lies in $V_i$, and hence $r\in V_i$. Thus $r$ belongs to all $n+2$ sets, and the covering dimension is not at most $n$. $\blacksquare$
