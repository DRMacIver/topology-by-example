---
name: Separable locally connected Lindelof nondegenerate T1 biconnected spaces are not countable dense homogeneous
kind: implication
hypotheses: [separable, locally-connected, lindelof, t1, nondegenerate, biconnected]
conclusion: ~countable-dense-homogeneous
status: lean
lean: TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
---
## Statement

No [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [Lindelöf](../properties/lindelof.md), [$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Such a space $ is hyperconnected and admits a nonempty countable open subset $, which is automatically dense. If $ were countable dense homogeneous, then for every  \in X$ an autohomeomorphism mapping $ onto  \cup \{x\}$ would show that  \cup \{x\}$ is a countable open neighbourhood of $. By the Lindelöf property, countably many such neighbourhoods cover $, so $ is countable. Since $ is connected, $, and nondegenerate, both $ and  \setminus \{x_0\}$ are countable dense subsets, contradicting countable dense homogeneity. $\blacksquare$
