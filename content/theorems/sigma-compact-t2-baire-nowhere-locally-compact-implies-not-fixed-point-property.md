---
name: Nowhere locally compact σ-compact Hausdorff Baire spaces lack the fixed-point
  property
kind: implication
hypotheses:
- t2
- baire
- sigma-compact
- nowhere-locally-compact
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_fixedPointProperty
---
## Statement

No [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that is both [$\sigma$-compact](../properties/sigma-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

By the Baire category theorem such a space must be empty, whereas every space with the fixed-point property is nonempty. $\blacksquare$
