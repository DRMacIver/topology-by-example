---
value: false
status: lean
lean: TopologyByExample.MediumCluster10.columnLimitGrid_not_semiregularSpace
---
## Proof

The complement of the set of column limit points is an open neighbourhood $U$ of the corner point. However, every open neighbourhood $W$ of the corner point contains all but finitely many grid points of column $0$, so $c_0 \in \overline{W}$ and the open set $\{c_0\} \cup (W \cap (\{0\} \times \mathbb{N}))$ lies in $\overline{W}$. Thus $c_0 \in \operatorname{int}(\overline{W}) \setminus U$, so no regular open neighbourhood of the corner is contained in $U$. $\blacksquare$
