---
value: false
status: lean
lean: TopologyByExample.PengWuVec.meagre_not_separable
---
Suppose $D \subseteq X$ is countable and dense. Then its projection $D_0$ to $V$ is countable
and dense in $V$. Each point of $D_0$ is a finite linear combination of generators $w_\beta$,
so its support is bounded below some countable ordinal. Taking an ordinal $\gamma < \omega_1$
strictly above the supports of all points in $D_0$, every point of $D_0$ vanishes at coordinate
$\gamma$. On the other hand, $w_{\gamma+1}(\gamma) \neq 0$, so the open set
$\{v \in V : v(\gamma) \neq 0\}$ is nonempty and disjoint from $D_0$, contradicting density.
$\blacksquare$
