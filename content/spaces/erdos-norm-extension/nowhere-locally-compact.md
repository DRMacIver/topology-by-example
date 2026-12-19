---
value: true
status: lean
lean: TopologyByExample.ErdosNormExtension.nowhereLocallyCompactSpace
---
The dyadic presentation $E_d$ of complete Erdős space is nowhere locally compact. Indeed, if a compact set $K \subseteq E_d$ contained a ball $B(y, \varepsilon) \cap E_d$, it would contain a point $x$ with $x_n = 0$ for all $n \ge N$ (truncations of $y$ converge to $y$) at distance less than $\varepsilon/2$ from $y$, and then the points $x + 2^{-m} e_{N+k}$ ($k \in \mathbb N$) with $2^{-m} < \varepsilon/2$; these lie in $K$ and are pairwise at distance at least $2^{-m}$, which is impossible in a compact set.

The point $p$ is not isolated, since $g(e_k) \to p$ in $\mathbb R^{\mathbb N} \times \mathbb R$: every coordinate of $e_k$ is eventually $0$ and $\lVert e_k \rVert = 1$. So a compact set $K \subseteq Y$ with nonempty interior would have a point $q \ne p$ in its interior. Choose a closed neighbourhood $F$ of $q$ missing $p$. Then $K \cap F$ is a compact subset of the open copy $g[E_d] = Y \setminus \{p\}$ of $E_d$ with $q$ in its interior, which is impossible. $\blacksquare$
