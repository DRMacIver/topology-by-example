---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOneTychonoffBouquet.countablyMetacompactSpace
---
## Proof

Both $\omega_1$ and $T$ are countably metacompact, so $D = \omega_1 \sqcup T$ is countably metacompact by [the disjoint sum transfer for countable metacompactness](../../theorems/sum-countably-metacompact.md). Given a countable open cover $\mathcal{U}$ of $X$, pick a member $U_0 \in \mathcal{U}$ containing $a$ and an open ball $B_r(a) \subseteq U_0$. Pull $\mathcal{U}$ back to $b(D) \cong D$, take a point-finite open refinement on $D$, and thicken each member by a small uniform distance around $q$ into $X \setminus \overline{B_{r/2}(a)}$. On the remaining metrizable part of each petal bounded away from $a$ and $b(D)$, take a locally finite open refinement. The union of $B_r(a)$, the thickened base refinement, and the petal refinements is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
