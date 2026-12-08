---
name: Nowhere locally compact σ-compact Hausdorff Baire spaces have no dispersion
  point
kind: implication
hypotheses:
- t2
- baire
- sigma-compact
- nowhere-locally-compact
conclusion: ~has-dispersion-point
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_hasDispersionPoint
---
## Statement

No [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that is both [$\sigma$-compact](../properties/sigma-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) [has a dispersion point](../properties/has-dispersion-point.md).

## Proof

By the Baire category theorem such a space must be empty, whereas any space with a dispersion point is nonempty. $\blacksquare$
