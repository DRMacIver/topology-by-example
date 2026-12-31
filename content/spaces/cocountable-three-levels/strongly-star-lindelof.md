---
value: true
status: lean
lean: TopologyByExample.CocountableThreeLevels.stronglyStarLindelof
---
Given an open cover, choose a member $U_h$ containing $h$ for each
$h\in H$. Each $M\setminus U_h$ is countable. Their union has size at
most $\mathfrak c$, so some $z\in M$ belongs to all the $U_h$.

Fix $h_0\in H$. Add to $z$ the countably many points of $L\cup M$
missed by $U_{h_0}$. The [star](../../properties/strongly-star-lindelof.md) of the resulting set contains the set
itself, all of $H$, and all of $U_{h_0}$, so it is the whole space.
$\blacksquare$
