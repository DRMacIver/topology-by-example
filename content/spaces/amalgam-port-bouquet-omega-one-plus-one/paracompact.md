---
value: true
status: lean
lean: TopologyByExample.LiphamPort.PortOmegaOnePlusOne.paracompactSpace
---
## Proof

The space $Y$ is metrizable and $P$ is closed and discrete in $Y$, so there is a discrete
family of open sets $D_q \ni q$, $q \in P$. For an open set $O$ of the closed subspace
$S = B \cup K$ put $\widehat{O} = O \cup \bigcup_b \bigcup_{\iota_b(q) \in O} \iota_b(D_q \setminus P)$,
an open set of $X$ meeting $S$ in $O$.

Let $\mathcal{U}$ be an open cover of $X$. The space $S$ is the sum of the compact space $[0, \omega_1]$ and the
discrete space $K$, hence paracompact; let $(O_i)$ be a locally finite open cover of $S$ such that each
$O_i$ lies in some $U_i \in \mathcal{U}$. The family $(\widehat{O_i})$ is locally finite in $X$: near a
point of $S$ this follows from local finiteness in $S$, and a small neighbourhood of a point
$\iota_b(y)$, $y \notin P$, meets only those $\widehat{O_i}$ for which $O_i$ contains $\iota_b(q)$, for
the one port $q$ whose set $D_q$ it can meet. So the sets $V_i = \widehat{O_i} \cap U_i$ form a locally
finite family of open sets, each inside a member of $\mathcal{U}$, covering $S$.

By [normality](normal.md) there is an open $A \supseteq S$ with $\overline{A} \subseteq \bigcup_i V_i$.
For each $b$ take a locally finite open cover $\mathcal{W}_b$ of $Y$ refining
$\{\iota_b^{-1}(U) : U \in \mathcal{U}\}$, and add to the $V_i$ all the sets
$\iota_b\bigl(W \setminus \iota_b^{-1}(\overline{A})\bigr)$ with $W \in \mathcal{W}_b$. These are open,
because $\iota_b^{-1}(\overline{A})$ contains every port. The enlarged family covers $X$, refines
$\mathcal{U}$ and is locally finite. $\blacksquare$
