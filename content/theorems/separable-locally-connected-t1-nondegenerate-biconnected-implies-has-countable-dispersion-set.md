---
name: Separable locally connected nondegenerate T1 biconnected spaces have a countable dispersion set
kind: implication
hypotheses: [separable, locally-connected, t1, nondegenerate, biconnected]
conclusion: has-countable-dispersion-set
status: lean
lean: TopologyByExample.hasCountableDispersionSet_of_separable_locallyConnected_t1_biconnected
---
## Statement

Every [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [$T_1$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space [has a countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

As a locally connected, $T_1$, nondegenerate, biconnected space, $X$ is hyperconnected, so every dense subset is connected and nondegenerate. Let $D$ be a countable dense subset of $X$. For any connected subset $C \subseteq X \setminus D$, its complement $X \setminus C$ contains $D$ and is therefore dense, connected, and nondegenerate; by biconnectedness, $C$ has at most one point. Thus $X \setminus D$ is totally disconnected. $\blacksquare$
