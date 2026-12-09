---
value: true
status: lean
lean: TopologyByExample.telophase_hereditarilyParacompactSpace
---
Let $S$ be any subspace of the telophase space. If $S$ omits either doubled endpoint $1$ or $1^*$, then $S$ embeds in the complement of that endpoint, which is homeomorphic to the unit interval $[0, 1]$ and hence metrizable and paracompact. Otherwise both $1$ and $1^*$ belong to $S$. Given an open cover $\mathcal{U}$ of $S$, pick members $U_0 \ni 1$ and $U_1 \ni 1^*$; there is $r < 1$ such that every point of $S$ with coordinate greater than $r$ lies in $U_0 \cup U_1$. Put $m = (r + 1)/2$ and $m' = (r + m)/2$. The open subspace $A = \{z \in S : \pi(z) < m\}$ embeds in $[0, 1]$ and is therefore paracompact, so $\mathcal{U}$ restricts on $A$ to a locally finite open refinement $\{V_\beta\}$. Intersecting each $V_\beta$ with $\{\pi < m'\}$ and adjoining $U_0$ and $U_1$ yields a locally finite open refinement of $\mathcal{U}$ covering $S$. $\blacksquare$
