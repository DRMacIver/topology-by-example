---
value: true
status: lean
lean: TopologyByExample.KnasterTychonoffPlankBouquet.countablyMetacompactSpace
---
## Proof

Let $\mathcal{U}$ be a countable open cover of $B(D)$. We construct a point-finite open refinement $\mathcal{V}$ of $\mathcal{U}$ in three parts.

*Apex.* Choose one set $U_0 \in \mathcal{U}$ with $a \in U_0$, and include $U_0$ in $\mathcal{V}$.

*Bottom copy of $D$.* The family $\{\beta^{-1}(U) : U \in \mathcal{U}\}$ is a countable open cover of $D$. Because the [Tychonoff plank](../tychonoff-plank/index.md) is compact, hence countably paracompact and [countably metacompact](../../theorems/countably-paracompact-implies-countably-metacompact.md), it has a point-finite open refinement $\mathcal{W}$. For each $W \in \mathcal{W}$, choose $U_W \in \mathcal{U}$ with $W \subseteq \beta^{-1}(U_W)$ and set $G_W = U_W \cap S(W)$. Each $G_W$ is open, satisfies $G_W \subseteq U_W$, and covers $\beta(W)$; moreover, $a \notin G_W$, and any point $\beta(x)$ or $\pi(x, z)$ lying in $G_W$ satisfies $x \in W$, so every point of $B(D)$ belongs to only finitely many sets $G_W$.

*Open petals.* For each $x \in D$, the open fibre $K^{\circ}$ is metrizable and hence paracompact, so the open cover $\{\{z \in K^{\circ} : \pi(x, z) \in U\} : U \in \mathcal{U}\}$ has a point-finite open refinement $\mathcal{P}_x$. Pushing each $P \in \mathcal{P}_x$ forward to the open set $\pi(x, P)$ covers $\pi(x, K^{\circ})$, refines $\mathcal{U}$, avoids $a$ and $\beta(D)$, and meets only the $x$-th fibre, where it is point-finite.

Taking $\mathcal{V} = \{U_0\} \cup \{G_W : W \in \mathcal{W}\} \cup \bigcup_{x \in D} \{\pi(x, P) : P \in \mathcal{P}_x\}$ gives a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
