---
name: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are not countable dense homogeneous
kind: implication
hypotheses: [separable, locally-connected, lindelof, homogeneous, t1, nondegenerate, biconnected]
conclusion: ~countable-dense-homogeneous
status: lean
lean: TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
---
## Statement

No [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [Lindelöf](../properties/lindelof.md), [homogeneous](../properties/homogeneous.md), [$T_1$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

As above, $X$ is countable, and since $X$ is connected, $T_1$, and nondegenerate, no singleton is open. Hence both $X$ and $X \setminus \{x_0\}$ are countable dense subsets of $X$, yet no bijection of $X$ can map $X$ onto a proper subset. $\blacksquare$
