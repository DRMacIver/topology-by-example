---
value: true
status: lean
lean: TopologyByExample.GatedBetaFan.colimitGated_locallyConnected
---
Given a point $x \in X_m$ and an open neighbourhood $U \ni x$, pick a connected open neighbourhood $W_0$ of $x$ in $X_m$ with $\overline{W_0} \subseteq U \cap X_m$. Using the tube lemma and local connectedness of $G$, inductively choose connected open neighbourhoods $C_k \ni o$ in $G$ such that $\overline{W_k \times C_k} \subseteq U \cap X_{m+k+1}$ and set $W_{k+1} = W_k \times C_k$. The increasing union $\bigcup_k W_k$ is a connected open neighbourhood of $x$ inside $U$. $\blacksquare$
