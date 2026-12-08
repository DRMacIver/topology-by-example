---
name: Nowhere locally compact σ-compact Hausdorff Baire spaces are not contractible
kind: implication
hypotheses:
- t2
- baire
- sigma-compact
- nowhere-locally-compact
conclusion: ~contractible
status: lean
lean: TopologyByExample.PolishSpaces.sigmaCompact_t2_baire_nowhereLocallyCompact_not_contractible
---
## Statement

No [Hausdorff](../properties/t2.md) [Baire](../properties/baire.md) space that is both [$\sigma$-compact](../properties/sigma-compact.md) and [nowhere locally compact](../properties/nowhere-locally-compact.md) is [contractible](../properties/contractible.md).

## Proof

By the Baire category theorem such a space must be empty, whereas every contractible space is nonempty. $\blacksquare$
