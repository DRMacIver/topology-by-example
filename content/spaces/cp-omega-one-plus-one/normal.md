---
value: false
status: lean
lean: TopologyByExample.CpOrdinal.not_normalSpace_pointwiseFunctionSpace
---
For $\alpha<\omega_1$ let $b_\alpha$ be the indicator function of $[0,\alpha]$. The functions $b_\alpha$ form [a closed discrete set](lindelof.md). So $B_S=\{b_\alpha:\alpha\in S\}$ is closed for every $S\subseteq\omega_1$.

*Claim.* Let $S\subseteq\omega_1$ be uncountable and let $U$ be an open set that contains $B_S$. Then there is $\beta<\omega_1$ such that $b_\gamma\in\overline U$ for all $\gamma$ with $\beta\le\gamma<\omega_1$.

For each $\alpha\in S$ there is a finite set $F_\alpha\subseteq[0,\omega_1]$ such that $U$ contains every continuous function that agrees with $b_\alpha$ on $F_\alpha$. By the [Δ-system lemma](../../theorems/finite-delta-system.md) there are an uncountable set $S'\subseteq S$ and a finite set $R$ with $F_\alpha\cap F_{\alpha'}=R$ for all distinct $\alpha,\alpha'\in S'$. Choose $\beta<\omega_1$ such that all countable ordinals in $R$ are at most $\beta$.

Let $\beta\le\gamma<\omega_1$, and let $G\subseteq[0,\omega_1]$ be finite. We show that $U$ contains a function that agrees with $b_\gamma$ on $G$. Choose $\delta<\omega_1$ such that all countable ordinals in $G$ are at most $\delta$. The sets $F_\alpha\setminus R$ with $\alpha\in S'$ are pairwise disjoint, so only countably many of them meet the countable set $[0,\delta]$. Hence there is $\alpha\in S'$ with $\alpha>\gamma$ and $F_\alpha\cap[0,\delta]\subseteq R$. Let $x\in F_\alpha\cap G$. If $x<\omega_1$, then $x\le\delta$, so $x\in R$ and $x\le\beta\le\gamma<\alpha$. Then $b_\alpha(x)=1=b_\gamma(x)$. If $x=\omega_1$, then $b_\alpha(x)=0=b_\gamma(x)$. So $b_\alpha$ and $b_\gamma$ agree on $F_\alpha\cap G$. The space $[0,\omega_1]$ is compact and Hausdorff, so there is a continuous function $g$ that agrees with $b_\alpha$ on $F_\alpha$ and with $b_\gamma$ on $G$. Then $g\in U$. This proves the claim.

Now let $S$ and $T$ be disjoint uncountable subsets of $\omega_1$. The sets $B_S$ and $B_T$ are closed and disjoint. Suppose that they have disjoint open neighbourhoods $U$ and $V$. By the claim there is $\gamma\in T$ with $b_\gamma\in\overline U$. But $V$ is a neighbourhood of $b_\gamma$ that misses $U$, a contradiction. $\blacksquare$
