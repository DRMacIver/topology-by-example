---
name: Nowhere locally compact σ-compact Hausdorff Baire spaces admit no topological
  group structure
kind: implication
hypotheses:
- t2
- baire
- sigma-compact
- nowhere-locally-compact
conclusion: ~admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_admitsTopologicalGroupStructure
---
## Statement

No [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that is both [$\sigma$-compact](../properties/sigma-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) [admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

By the Baire category theorem such a space must be empty, whereas every group has an identity element and is nonempty. $\blacksquare$
