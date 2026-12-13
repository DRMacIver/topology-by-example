---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.columnLimitGrid_not_countablyParacompactSpace
---
## Proof

Consider the countable open cover consisting of the complement of the column limits together with the sets $U_n = \{c_n\} \cup (\{n\} \times \mathbb{N})$ for $n \in \mathbb{N}$. In any open refinement $\mathcal{V}$, each $c_n$ must lie in a distinct member $V_n \in \mathcal{V}$ (since any member containing $c_n$ is contained in $U_n$). Every $V_n$ contains all but finitely many grid points of column $n$, and every open neighbourhood $W$ of the corner contains all but finitely many grid points overall, so $W$ meets every $V_n$. Thus $\mathcal{V}$ is not locally finite at the corner, and the space is not countably paracompact. $\blacksquare$
