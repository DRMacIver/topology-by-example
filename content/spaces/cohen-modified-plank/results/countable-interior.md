---
name: Countable subsets below the top edge
status: lean
lean: TopologyByExample.CohenModifiedPlank.countable_interior_clopen_discrete
---
## Statement

Every countable subset $S \subseteq X \setminus E$ disjoint from the top edge is clopen and discrete in $X$.

## Proof

Every point of $S$ is isolated in $X$, so $S$ is open and discrete. To see that $S$ is closed, let $x \in X \setminus S$. If $x \notin E$, then $\{x\}$ is an open neighbourhood of $x$ disjoint from $S$. If $x = (\alpha, \omega_1) \in E$, the set of second coordinates of points in $S$ is a countable subset of $\omega_1$ and therefore has a countable upper bound $\gamma < \omega_1$ (taking $\gamma = 0$ if $S$ is empty). Any basic neighbourhood of $x$ with vertical factor $(\gamma, \omega_1]$ is disjoint from $S$. Thus $X \setminus S$ is open, so $S$ is closed. $\blacksquare$
