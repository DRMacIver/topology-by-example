---
property: lindelof
value: true
status: lean
lean: TopologyByExample.CocountableTopology.lindelofSpace
---
Let $\mathcal{U}$ be an open cover of $X$. If $X$ is empty, the empty subfamily
covers it. Otherwise choose a point $x \in X$ and a member $U_0 \in \mathcal{U}$
containing it. Then $U_0$ is a nonempty open set, so $X \setminus U_0$ is countable.
Choosing for each point of $X \setminus U_0$ one member of $\mathcal{U}$ containing it,
and adding $U_0$, gives a countable subcover. $\blacksquare$
