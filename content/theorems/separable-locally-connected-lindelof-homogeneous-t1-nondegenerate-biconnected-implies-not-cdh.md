---
name: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are not countable dense homogeneous
kind: implication
hypotheses: [separable, locally-connected, lindelof, homogeneous, t1, nondegenerate, biconnected]
conclusion: ~countable-dense-homogeneous
status: lean
lean: TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
---
## Statement

No [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [Lindelöf](../properties/lindelof.md), [homogeneous](../properties/homogeneous.md), [$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

As above, $ is countable, and since $ is connected, $, and nondegenerate, no singleton is open. Hence both $ and  \setminus \{x_0\}$ are countable dense subsets of $, yet no bijection of $ can map $ onto a proper subset. $\blacksquare$
