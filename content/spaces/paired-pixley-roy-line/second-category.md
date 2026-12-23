---
value: false
status: lean
lean: fun h ↦ h TopologyByExample.PairedPixleyRoy.isMeagre_univ
---
The space $Z$ is a [countable union of nowhere dense sets](../pixley-roy-line/second-category.md) $M_n$, and we can take them closed. Let $P_n$ be the set of all points of $X$ that meet $M_n$. These sets cover $X$, and they are closed, since the complement of $P_n$ is $(Z\setminus M_n)^*$. Let $U\subseteq Z$ be a nonempty open set. Then $U\setminus M_n$ is nonempty and open, and so there is a point of $X$ contained in it. This point is in $U^*$ but not in $P_n$. So the closed set $P_n$ has empty interior, and it is nowhere dense. $\blacksquare$
