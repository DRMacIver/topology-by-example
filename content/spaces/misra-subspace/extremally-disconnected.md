---
value: false
status: lean
lean: TopologyByExample.MisraSubspace.not_extremallyDisconnected
---
## Proof

Partition the cells $\{a_{0,\beta} : \beta < \omega_1\}$ of row $0$ into two uncountable sets $A$ and $B$. Both $A$ and $B$ are open in $M$, being unions of isolated singletons. Every open neighbourhood of $c_0$ omits only countably many cells of row $0$, so it meets both $A$ and $B$; in particular, $c_0 \in \overline{B}$. On the other hand, $A$ is open and disjoint from $B$, so $A \cap \overline{B} = \emptyset$. If $\overline{B}$ were open, it would be an open neighbourhood of $c_0$ and would therefore meet $A$, a contradiction. Thus $\overline{B}$ is not open, and $M$ is not extremally disconnected. $\blacksquare$
