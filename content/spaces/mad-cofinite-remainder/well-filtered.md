---
value: false
status: lean
lean: TopologyByExample.MadCofinite.not_wellFilteredSpace
---
For a finite set $F\subseteq\mathcal A$ let $K_F=\{p_A:A\in\mathcal A\setminus F\}$. An open set containing a point of
$P$ contains all but finitely many points of $P$, so $K_F$ is compact. It is saturated, since [$X$ is T₁](t1.md). The
family of all $K_F$ is filtered, as $K_F\cap K_G=K_{F\cup G}$. Its intersection is empty, but no $K_F$ is empty. So
the definition of well-filteredness fails for the open set $\emptyset$. $\blacksquare$
