---
name: Separable locally connected Lindelof nondegenerate T1 biconnected spaces are not countable dense homogeneous
kind: implication
hypotheses: [separable, locally-connected, lindelof, t1, nondegenerate, biconnected]
conclusion: ~countable-dense-homogeneous
status: lean
lean: TopologyByExample.not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
---
## Statement

No [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [Lindelöf](../properties/lindelof.md), [$T_1$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Such a space $X$ is hyperconnected and admits a nonempty countable open subset $U$, which is automatically dense. If $X$ were countable dense homogeneous, then for every $x \in X$ an autohomeomorphism mapping $U$ onto $U \cup \{x\}$ would show that $U \cup \{x\}$ is a countable open neighbourhood of $x$. By the Lindelöf property, countably many such neighbourhoods cover $X$, so $X$ is countable. Since $X$ is connected, $T_1$, and nondegenerate, both $X$ and $X \setminus \{x_0\}$ are countable dense subsets, contradicting countable dense homogeneity. $\blacksquare$
