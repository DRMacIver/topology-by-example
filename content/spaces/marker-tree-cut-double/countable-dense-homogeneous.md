---
value: false
status: lean
lean: TopologyByExample.MarkerCut.MarkerDoubleCut.not_countableDenseHomogeneousSpace
---
## Proof

Let $D$ be a countable dense subset of $X$ and put $D_1 = D \setminus \{p\}$ and $D_2 = D_1 \cup \{p\}$. The point $p$ is not isolated, since $X$ is a [connected](has-dispersion-point.md) metric space with more than one point. So $D_1$ and $D_2$ are countable dense sets. [Every homeomorphism fixes $p$](homeomorphism-fixed-point-property.md), and $p \notin D_1$, so no homeomorphism maps $D_1$ onto $D_2$. $\blacksquare$
