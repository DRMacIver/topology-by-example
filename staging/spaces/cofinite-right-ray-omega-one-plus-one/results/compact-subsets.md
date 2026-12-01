---
name: Compactness of all subsets
status: lean
lean: TopologyByExample.CofiniteRightRayOmegaOnePlusOne.isCompact_any
order: 2
---
## Statement

Every subset of $X$ is compact.

## Proof

Let $S$ be nonempty and consider an open cover of $S$. Some member contains the least point $m$ of $S$ and hence contains a basic set $[\alpha,\omega_1]\setminus F$ containing $m$. Since $\alpha\leq m$, this member covers $S\setminus F$. The remaining points lie in a finite set, so finitely many more members suffice. The empty set is compact as well. $\blacksquare$
