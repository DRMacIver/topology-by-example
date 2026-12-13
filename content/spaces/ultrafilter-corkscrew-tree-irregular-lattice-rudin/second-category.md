---
value: false
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.uctIrregularLatticeRudin_not_secondCategory
---
For each $k \in \mathbb{N}$, let $D_k = \{w \in X : d(w) \le k\}$. Then $X = \bigcup_{k \in \mathbb{N}} D_k$. Each $D_k$ is closed: $\iota^{-1}(D_k) = S$, and for every $w \in X$ the preimage $c_w^{-1}(D_k)$ is $H_{\mathcal{U}}$ when $d(w) < k$, is $\{a^-\} \cup R_0$ when $d(w) = k$, and is $R_0$ when $d(w) > k$, all of which are closed in $H_{\mathcal{U}}$. Moreover, each $D_k$ has empty interior: any open set $U \subseteq D_k$ containing a point $x$ has $a^- \in c_x^{-1}(U)$, so $c_x^{-1}(U)$ contains a tail of $H_{\mathcal{U}}$ and thus an ordinary point $p \in H_{\mathcal{U}}^{\circ}$, giving $(x, p) \in U$ of depth $d(x) + 1$; repeating $k + 1$ times yields a point of $U$ of depth exceeding $k$, contradicting $U \subseteq D_k$. Thus $X$ is a countable union of closed nowhere dense sets and is therefore meagre. $\blacksquare$
