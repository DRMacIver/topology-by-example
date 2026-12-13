---
value: true
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_semiregularSpace
---
We show that the regular open sets form a base for $X$.

*Non-base points.* If $x \in X \setminus \iota(S)$ and $W$ is an open neighbourhood of $x$, there exist an open set $U$ and a closed set $K$ with $x \in U \subseteq K \subseteq W$ (constructed from the clopen neighbourhoods in $H_{\mathcal{U}}$). Then $\operatorname{int}(\overline{U})$ is a regular open neighbourhood of $x$ contained in $K \subseteq W$.

*Base points.* Let $x = \iota(b) \in W$ with $W$ open, and set $U_S = \iota^{-1}(W)$. For each $w \in W$, choose $N(w) \ge 2$ such that the closed tail of $H_{\mathcal{U}}$ from level $N(w)$ onwards maps into $W$ under $c_w$. Let $U$ be the descendant hull of $\iota(U_S)$ grown along the open tails from level $N(w) + 2$, and let $K$ be the union of $\iota(S)$, $U$, and all children $(w, p)$ with $w \in U$ and $p$ in the closed tail from level $N(w) + 2$. Then $U$ is open, $K$ is closed, and $U \subseteq K$. Every point of $K \setminus \iota(S)$ lies in $W$. If $\iota(c) \in \operatorname{int}(\overline{U}) \setminus W$, then $c_{\iota(c)}^{-1}(\operatorname{int}(\overline{U}))$ contains an ordinary point $p \in H_{\mathcal{U}}^{\circ}$, forcing $(\iota(c), p) \in \overline{U} \subseteq K$, which is impossible because $\iota(c) \notin U$. Thus $\operatorname{int}(\overline{U})$ is a regular open neighbourhood of $\iota(b)$ contained in $W$. $\blacksquare$
