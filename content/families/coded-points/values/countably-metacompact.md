---
property: countably-metacompact
value: false
status: lean
lean: TopologyByExample.CodedPoints.not_countablyMetacompactSpace
---
We use the points $\zeta_\xi$ from the [description of the space](../index.md). The infinite set $N$ is the disjoint union of uncountable sets $N_0,N_1,\dots$. Let $F_n$ be the set of all $\zeta_\xi$ with $\xi\in N_i$ for some $i\ge n$. These sets are closed, decreasing, and they have empty intersection. If the space were countably metacompact, then there would be [open sets $G_n\supseteq F_n$ with empty intersection](../../../theorems/countably-metacompact-decreasing-closed-sets.md). For $\xi\in N_i$ let $V_\xi=G_i$. This is a neighbourhood of $\zeta_\xi$. All heights are at most $1$. So by the fifth fact there are $\xi_i\in N_i$ such that the sets $V_{\xi_i}=G_i$ have a common point, a contradiction. $\blacksquare$
