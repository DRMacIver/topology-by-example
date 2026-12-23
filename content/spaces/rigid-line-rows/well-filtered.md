---
value: false
status: lean
lean: TopologyByExample.RigidLineRows.not_wellFilteredSpace
---
For a finite set $F\subseteq J$ let $K_F=J\setminus F$. This set is compact, since [$J$ is
Noetherian](../rigid-line-space/noetherian.md), and it is saturated, since [$X$ is T₁](t1.md). The family of all $K_F$
is filtered, as $K_F\cap K_G=K_{F\cup G}$. Its intersection is empty, but no $K_F$ is empty, since $J$ is infinite. So
the definition of well-filteredness fails for the open set $\emptyset$. $\blacksquare$
