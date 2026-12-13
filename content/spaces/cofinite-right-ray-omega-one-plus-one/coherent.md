---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.cofiniteRightRayOmegaOnePlusOne_coherentSpace
---
## Proof

Every subset $S$ of the space is compact: if $S$ is non-empty and $\mathcal{U}$ is an open cover of $S$, let $\alpha$ be the least element of $S$ in the well-ordering of $\omega_1 + 1$, and pick $U_0 \in \mathcal{U}$ containing $\alpha$. By definition of the topology, $U_0$ contains all points $\ge \alpha$ except finitely many, so $S \setminus U_0$ is finite and can be covered by finitely many further members of $\mathcal{U}$. In particular, the intersection of any two compact saturated subsets is compact, so the space is coherent. $\blacksquare$
