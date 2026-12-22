---
value: false
status: lean
lean: TopologyByExample.SymmetricRows.not_countablyMetacompact
---
Let $U_i$ contain all points except the origins $a_j$ with $j\ne i$.
These sets form a countable open cover. Indeed, at $b_{j,k}$ level $k+1$
avoids all origins, and no origin is adjacent to any $c_f$ or to another
origin.

Given an open refinement covering the space, choose a member $V_i$
containing $a_i$ for each $i$. These members are distinct since no
$U_j$ contains two origins. Yet the $V_i$ have a
[common point](results/common-point.md), so the refinement is not
point-finite. $\blacksquare$
