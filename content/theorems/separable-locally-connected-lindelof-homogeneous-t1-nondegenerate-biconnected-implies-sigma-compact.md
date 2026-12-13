---
name: Separable locally connected Lindelof homogeneous nondegenerate T1 biconnected spaces are sigma-compact
kind: implication
hypotheses: [separable, locally-connected, lindelof, homogeneous, t1, nondegenerate, biconnected]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.sigmaCompactSpace_of_separable_locallyConnected_lindelof_homogeneous_t1_biconnected
---
## Statement

Every [separable](../properties/separable.md), [locally connected](../properties/locally-connected.md), [Lindelöf](../properties/lindelof.md), [homogeneous](../properties/homogeneous.md), [$](../properties/t1.md), [nondegenerate](../properties/nondegenerate.md), [biconnected](../properties/biconnected.md) space is [$\sigma569Xcompact](../properties/sigma-compact.md).

## Proof

Such a space $ has a nonempty countable open subset $. By homogeneity, the autohomeomorphic translates of $ form an open cover of $; by the Lindelöf property, countably many of them cover $, so $ is countable and therefore a countable union of compact singletons. $\blacksquare$
