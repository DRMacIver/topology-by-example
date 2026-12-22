---
value: false
status: lean
lean: TopologyByExample.OrdinalChainStar.not_countablyMetacompact
---
## Proof

Partition the ordinals $\alpha<\omega_1$ into nonempty classes $A_0,A_1,\dots$, and let $W_n=\bigcup_{\alpha\in A_n}U_\alpha$. The sets $W_n$ form a countable open cover. Let $\mathcal V$ be an open cover refining it. For each $n$ choose $\alpha_n\in A_n$ and $V_n\in\mathcal V$ containing $(\alpha_n,0)$. The only set $W_m$ containing $(\alpha_n,0)$ is $W_n$, so $V_n\subseteq W_n$. If $V_m=V_n$, then $(\alpha_m,0)\in W_n$, and $m=n$. So the sets $V_n$ are distinct. Each contains $r$, since $(\alpha_n,0)\le r$, and $\mathcal V$ is not point finite. $\blacksquare$
