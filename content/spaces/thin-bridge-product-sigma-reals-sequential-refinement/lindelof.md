---
value: true
status: lean
lean: TopologyByExample.LiphamThin.ThinRefinement.lindelofSpace
---
## Proof

Let $\mathcal U$ be an open cover of $X$. Take $U_0\in\mathcal U$ with $p\in U_0$, a neighbourhood $V$ of $p$ in $Z$ with $V\setminus S\subseteq U_0$, and for each $s\in S$ a member $U_s$ containing $s$. Every other point has a member of $\mathcal U$ that is a neighbourhood of it in $Z$. These neighbourhoods, together with $V$ and the sets $U_s$, have interiors that cover $Z$, and $Z$ is [Lindelöf](../thin-bridge-product-sigma-reals/lindelof.md). So countably many of them cover $Z$. The corresponding members of $\mathcal U$, with $U_0$ and the countably many $U_s$, cover $X$: a point covered by $V$ lies in $S$ or in $U_0$. $\blacksquare$
