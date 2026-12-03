---
name: Compactness of all subsets
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.isCompact_any
order: 2
---
## Statement

Every subset of $X$ is compact.

## Proof

The empty set is compact. Now let $S \subseteq X$ be nonempty, and let $\mathcal{U}$ be an open cover of $S$. Because $X = [0, \omega_1]$ is well-ordered, $S$ has a least element $m$. Choose $U_0 \in \mathcal{U}$ with $m \in U_0$, and choose a basic open set $[\alpha, \omega_1] \setminus F \subseteq U_0$ containing $m$, where $\alpha < \omega_1$ and $F \subseteq X$ is finite. Since $\alpha \le m$ and $m$ is the least element of $S$, every point of $S \setminus F$ lies in $[\alpha, \omega_1] \setminus F \subseteq U_0$. The remaining set $S \cap F$ is finite, so finitely many further members of $\mathcal{U}$ cover it. $\blacksquare$
