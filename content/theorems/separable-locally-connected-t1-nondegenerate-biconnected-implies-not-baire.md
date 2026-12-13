---
name: Separable locally connected nondegenerate T1 biconnected spaces are not Baire
kind: implication
hypotheses: [separable, locally-connected, t1, nondegenerate, biconnected]
conclusion: ~baire
status: lean
lean: TopologyByExample.not_baireSpace_of_separable_locallyConnected_t1_biconnected
---
## Statement

No [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [Baire](../properties/baire.md).

## Proof

Let $ be a countable dense subset of $. Because $ is hyperconnected and biconnected,  \setminus D$ cannot be dense, so  = X \setminus \overline{X \setminus D}$ is a nonempty countable open subset of $. Since $ is connected, $, and nondegenerate, every singleton $\{u\}$ ( \in U$) is closed with empty interior, so the countable intersection $\bigcap_{u \in U} (X \setminus \{u\})$ of dense open sets misses the nonempty open set $. $\blacksquare$
