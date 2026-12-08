---
name: Non-locally-compact homogeneous Hausdorff spaces are nowhere locally compact
kind: implication
hypotheses:
- homogeneous
- t2
- ~locally-compact
conclusion: nowhere-locally-compact
status: lean
lean: TopologyByExample.PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact
---
## Statement

Every [homogeneous](../properties/homogeneous.md) [Hausdorff](../properties/t2.md) space that is not [locally compact](../properties/locally-compact.md) is [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

If some point had a compact neighbourhood, homogeneity would give every point a compact neighbourhood, making the Hausdorff space locally compact. $\blacksquare$
