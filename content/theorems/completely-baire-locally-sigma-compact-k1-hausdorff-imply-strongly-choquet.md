---
name: 'Completely Baire locally σ-compact $k_1$-Hausdorff spaces are strongly Choquet'
kind: implication
hypotheses: [locally-sigma-compact, k1-hausdorff, completely-baire]
conclusion: strongly-choquet
status: lean
lean: TopologyByExample.BranchHedgehog.Choquet.of_k1
---
## Statement

Every [completely Baire](../properties/completely-baire.md)
[locally σ-compact](../properties/locally-sigma-compact.md)
[$k_1$-Hausdorff](../properties/k1-hausdorff.md) space is
[strongly Choquet](../properties/strongly-choquet.md).

## Proof

Each point has a neighbourhood covered by countably many
compact sets. These sets are
[closed](k1-hausdorff-implies-kc-space.md) and are Hausdorff
as subspaces. Compact Hausdorff spaces are
[strongly Choquet](weakly-locally-compact-r1-implies-strongly-choquet.md),
so the [local closed cover theorem](completely-baire-local-closed-covers-choquet.md)
applies. $\blacksquare$
