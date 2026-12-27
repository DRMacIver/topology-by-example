---
name: Complete Baireness by countable compactness
kind: implication
hypotheses: [regular, countably-compact]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_countablyCompact
---
## Statement

Every [regular](../properties/regular.md) [countably compact](../properties/countably-compact.md)
space is [completely Baire](../properties/completely-baire.md).

## Proof

Regularity and countable compactness pass to closed subspaces.
Thus each such subspace is [Baire](countably-compact-regular-implies-baire.md). $\blacksquare$
