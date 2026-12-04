---
value: true
status: lean
lean: TopologyByExample.UltrafilterCorkscrewTreeRudin.regularSpace
---
Let $F \subseteq X$ be closed and $x \in X \setminus F$. For every $w \in X \setminus F$, the preimage $c_w^{-1}(X \setminus F)$ is an open neighbourhood of $a^-$ in $H_{\mathcal{U}}$, hence contains a closed tail $T_{N_w}$ of levels $\ge N_w$ with $N_w \ge 2$, which in turn contains the open tail $O_{N_w + 2}$ and closed tail $T_{N_w + 2}$ (disjoint from level $0$).

If $x = (w_0, p_0)$ is a child node, choose a clopen neighbourhood $O_0$ of $p_0$ in $H_{\mathcal{U}}$ inside $c_{w_0}^{-1}(X \setminus F)$ avoiding $a^-$ and $R_0$, let $U$ be the descendant hull of $\{(w_0, p) : p \in O_0\}$ grown along $O_{N_w + 2}$, and let $K = U \cup \{(w, p) : w \in U, p \in T_{N_w + 2}\}$. If $x = a_m$ is an apex, choose for each $w \in X$ a clopen column neighbourhood $S_w \subseteq c_w^{-1}(X \setminus F)$ around $r_m$ in level $0$, and grow $U$ and $K$ similarly from $\{a_m\} \cup \{(w, p) : p \in S_w\}$. If $x = \iota(s)$ lies in stage $0$, regularity of $S$ gives an open $U_S \ni s$ and closed $K_S \supseteq U_S$ in $S$ avoiding $\iota^{-1}(F)$, and growing $U$ from $\iota(U_S)$ and $K$ from $\iota(K_S) \cup U$ along $O_{N_w + 2}$ and $T_{N_w + 2}$ produces an open $U \ni x$ and closed $K \supseteq U$ disjoint from $F$. Thus $X$ is regular. $\blacksquare$
