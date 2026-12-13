---
name: Locally connected nondegenerate T1 biconnected spaces with a countable dispersion set are separable
kind: implication
hypotheses: [locally-connected, has-countable-dispersion-set, t1, nondegenerate, biconnected]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
---
## Statement

Every [locally connected](../properties/locally-connected.md), [$T_1$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space with a [countable dispersion set](../properties/has-countable-dispersion-set.md) is [separable](../properties/separable.md).

## Proof

Such a space $X$ is hyperconnected. Let $D$ be a countable dispersion set of $X$. If $D$ were not dense, then $U = X \setminus \overline{D}$ would be a nonempty open subset of $X \setminus D$; by hyperconnectedness, $U$ would be dense and hence connected and nondegenerate, contradicting that $X \setminus D$ is totally disconnected. Thus $D$ is countable and dense. $\blacksquare$
