---
name: 'Regular $k_{\omega,1}$-spaces are hemicompact'
kind: implication
hypotheses: [regular, k-omega-1-space]
conclusion: hemicompact
status: lean
lean: TopologyByExample.SatA.regular_omega_hemicompact
---
## Statement

Every regular $k_{\omega,1}$-space is hemicompact. Regularity is needed only to separate points up to
topological indistinguishability: the $T_1$ case is the corresponding theorem for $T_1$ spaces.

## Proof

Let $X$ be regular and let $K_1 \subseteq K_2 \subseteq \cdots$ be compact sets covering $X$ such that a
set whose trace on every $K_n$ is closed in $K_n$ is closed in $X$. Let $q \colon X \to X_0$ be the
quotient onto the Kolmogorov quotient, the space obtained by identifying topologically
indistinguishable points. The map $q$ is open, and every open set of $X$ is a union of fibres of $q$.
The space $X_0$ is regular and $T_0$, hence $T_1$.

*The sets $q(K_n)$ witness the $k_{\omega,1}$ property of $X_0$.* They are compact and cover $X_0$. If
$A \subseteq X_0$ meets every $q(K_n)$ in a relatively closed set, then
$q^{-1}(A) \cap K_n = (q|_{K_n})^{-1}(A \cap q(K_n))$ is closed in $K_n$ for each $n$, so $q^{-1}(A)$ is
closed in $X$. Closed sets are unions of fibres too, so $A$ is closed in $X_0$.

Since $X_0$ is a $T_1$ $k_{\omega,1}$-space, it is hemicompact: there are compact sets $L_m$ with every
compact subset of $X_0$ in some $L_m$. The preimage $q^{-1}(L)$ of a compact set $L \subseteq X_0$ is
compact. Indeed, given an open cover $(U_i)$ of $q^{-1}(L)$, the sets $q(U_i)$ are open and cover $L$,
so finitely many of them do; each $U_i$ is a union of fibres, hence equal to $q^{-1}(q(U_i))$, so the
corresponding $U_i$ cover $q^{-1}(L)$. Now let $C \subseteq X$ be compact. Then $q(C)$ is compact, so
$q(C) \subseteq L_m$ for some $m$, and $C \subseteq q^{-1}(L_m)$. Thus the compact sets $q^{-1}(L_m)$
are cofinal among the compact subsets of $X$. $\blacksquare$
