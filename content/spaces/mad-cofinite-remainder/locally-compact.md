---
value: true
status: lean
lean: TopologyByExample.MadCofinite.locallyCompactSpace
---
The isolated points have compact neighbourhoods consisting of one point. Let $U$ be an open set containing $p_A$. The
set $U^\circ$ is an open set with $p_A\in U^\circ\subseteq U$. We show that it is compact.

By the theorem on [compact sets described by closed limits of isolated
points](../../theorems/isolated-points-closed-limits-compact-sets.md), applied as in the proof that [$X$ is
compact](compact.md), it suffices to show that $x\in U^\circ$ whenever $x$ is a closed limit of an infinite set
$T\subseteq U^\circ\cap\mathbb N$. Choose $B\in\mathcal A$ such that $T\cap B$ is infinite. The set $(T\cap
B)\cup\{p_B\}$ is closed. If $x\ne p_B$, then $x$ is not in $T\cap B$, as $x$ is not isolated, so the complement of
$(T\cap B)\cup\{p_B\}$ is an open set containing $x$ and omitting infinitely many points of $T$, a contradiction. So
$x=p_B$. If $p_B\notin U$, then $U^\circ\cap B=\emptyset$ by the definition of $U^\circ$, which contradicts $T\cap
B\subseteq U^\circ$. So $p_B\in U$, and then $x=p_B\in U^\circ$. $\blacksquare$
