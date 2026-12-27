---
name: 'Disjoint open sets inside an open cover with dense union'
kind: general
concerns:
  properties: [nodec]
status: lean
lean: TopologyByExample.NodecSpace.dense_partial_shrinking
---
## Statement

Let $(U_i)_{i\in I}$ be an open cover of a space $X$. There are pairwise
disjoint open sets $V_i\subseteq U_i$ with dense union.

## Proof

Well-order $I$ and put
$$
V_i=U_i\setminus\overline{\bigcup_{j<i}U_j}.
$$
Each $V_i$ is open and misses every earlier $V_j$. Given a nonempty
open set $G$, let $i$ be the first index with $G\cap U_i\ne\varnothing$.
Since $G$ is open and misses the union of the earlier $U_j$, it also
misses their union's closure. Hence $G\cap U_i\subseteq V_i$, so $G$
meets the union of the $V_i$. $\blacksquare$
