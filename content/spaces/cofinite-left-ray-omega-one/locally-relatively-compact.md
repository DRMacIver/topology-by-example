---
value: false
status: lean
lean: TopologyByExample.CofiniteLeftRayOmegaOne.not_locallyRelativelyCompactSpace
---
Let $\beta < \omega_1$ be an upper bound of the finite ordinals. We show that no open set $U$
containing $\beta$ has compact closure.

*The closure of $U$ contains every $y \ge \beta$.* The set $U$ contains $[0, \beta] \setminus F$ for
a finite set $F$, and so it contains every finite ordinal outside $F$, infinitely many points of
$[0, y]$. A neighbourhood of $y$ contains $[0, y] \setminus G$ for a finite set $G$, and so meets $U$.

*Compact sets are bounded.* The open sets $[0, \alpha]$, $\alpha < \omega_1$, cover the space, so a
compact set is covered by finitely many of them and lies in $[0, \alpha]$ for the largest such
$\alpha$.

Since $\omega_1$ has no greatest element, the set of $y \ge \beta$ is not bounded, so the closure of
$U$ is not compact. $\blacksquare$
