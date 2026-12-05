---
value: false
status: lean
lean: TopologyByExample.CompactParacompactProfiles.ultrafilterDoubledRationals_not_paracompactSpace
---
## Proof

For each $q \in \mathbb{Q}$, define
$$U_q = \mathbb{N} \sqcup (\mathbb{Q} \times \{0\}) \sqcup \{(q, 1)\} \subseteq X.$$
Each $U_q$ is open in $X$: $U_q \cap \mathbb{N} = \mathbb{N} \in \mathcal{F}$, $\{r \in \mathbb{Q} : (r, 0) \in U_q\} = \mathbb{Q}$ is open in $\mathbb{Q}$, and for the unique point $(q, 1) \in U_q \cap (\mathbb{Q} \times \{1\})$, $U_q \cap \mathbb{N} \in \mathcal{F}$ and $W = \mathbb{Q}$ is an open neighbourhood of $q$ with $W \setminus \{q\} \subseteq \mathbb{Q}$. The family $\{U_q : q \in \mathbb{Q}\}$ covers $X$, since $\mathbb{N} \sqcup (\mathbb{Q} \times \{0\}) \subseteq U_0$ and $(q, 1) \in U_q$ for every $q \in \mathbb{Q}$.

Suppose for contradiction that $X$ is paracompact, and let $\mathcal{V}$ be a locally finite open refinement of $\{U_q : q \in \mathbb{Q}\}$ covering $X$. For each $q \in \mathbb{Q}$, choose $V_q \in \mathcal{V}$ containing $(q, 1)$. Because $\mathcal{V}$ refines $\{U_r : r \in \mathbb{Q}\}$, there exists $r \in \mathbb{Q}$ with $V_q \subseteq U_r$; since $(q, 1) \in U_r$, we must have $r = q$, so $V_q \subseteq U_q$. In particular, $(q', 1) \notin V_q$ whenever $q' \ne q$, so the sets $V_q$ ($q \in \mathbb{Q}$) are pairwise distinct members of $\mathcal{V}$.

Because $\mathcal{V}$ is locally finite, the point $0 \in \mathbb{N} \subseteq X$ has an open neighbourhood $O$ meeting only finitely many members of $\mathcal{V}$. Since $0 \in O \cap \mathbb{N}$ and $O$ is open, $O \cap \mathbb{N} \in \mathcal{F}$. Likewise, for every $q \in \mathbb{Q}$, $(q, 1) \in V_q$ and $V_q$ is open, so $V_q \cap \mathbb{N} \in \mathcal{F}$. Because $\mathcal{F}$ is a filter, $(O \cap \mathbb{N}) \cap (V_q \cap \mathbb{N}) \in \mathcal{F}$ is nonempty, so $O$ meets $V_q$ for every $q \in \mathbb{Q}$. This contradicts local finiteness of $\mathcal{V}$ at $0$. Hence $X$ is not paracompact. $\blacksquare$
