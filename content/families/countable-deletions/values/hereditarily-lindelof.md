---
property: hereditarily-lindelof
value: true
when: [hereditarily-lindelof]
status: lean
lean: TopologyByExample.CountableDeletion.hereditarilyLindelof
---
Let $A\subseteq X'$ and cover it by open subsets of $X'$. For each $x\in A$
choose a covering set $U_x$ and an open neighbourhood $V_x$ of $x$ in $X$ such
that $V_x\setminus U_x$ is countable. In the original topology $A$ is
Lindelöf, so countably many of the $V_x$ cover it. The corresponding $U_x$
miss at most countably many points of $A$. Add one covering set for each
missed point. $\blacksquare$
