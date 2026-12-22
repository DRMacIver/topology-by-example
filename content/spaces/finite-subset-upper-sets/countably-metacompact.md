---
value: false
status: lean
lean: TopologyByExample.FiniteSubsetOrder.Upper.not_countablyMetacompact
---
## Proof

Choose distinct $i_0,i_1,\dots$ in $I$ and a partition of $G$ into sets $G_0,G_1,\dots$ with $\{i_k^-\}\in G_k$. The open sets $U_k=\bigcup_{x\in G_k}{\uparrow}(x,0)$ cover the space, and a point $(x,0)$ belongs to $U_k$ only if $x\in G_k$.

Let $\mathcal V$ be an open cover refining $\{U_k:k<\omega\}$. Choose $V_k\in\mathcal V$ containing $(\{i_k^-\},0)$. The only member of the cover that can contain $V_k$ is $U_k$, so $V_k$ does not contain $(\{i_m^-\},0)$ for $m\ne k$. Thus the sets $V_k$ are distinct. Since $(\{i_k^-\},0)<(\varnothing,3)$, all of them contain $(\varnothing,3)$, and $\mathcal V$ is not point finite. $\blacksquare$
