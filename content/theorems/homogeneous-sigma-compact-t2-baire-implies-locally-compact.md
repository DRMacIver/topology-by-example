---
name: Homogeneous σ-compact Hausdorff Baire spaces are locally compact
kind: implication
hypotheses:
- homogeneous
- sigma-compact
- t2
- baire
conclusion: locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_sigmaCompact_t2_baire_locallyCompact
---
## Statement

Every [homogeneous](../properties/homogeneous.md), [$\sigma$-compact](../properties/sigma-compact.md), [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space is [locally compact](../properties/locally-compact.md).

## Proof

The empty space is locally compact. Otherwise, by the Baire category theorem some compact set in a countable compact cover has nonempty interior, yielding a point with a compact neighbourhood. Homogeneity transfers a compact neighbourhood to every point, and in a Hausdorff space weak local compactness implies local compactness. $\blacksquare$
