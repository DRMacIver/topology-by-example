---
name: Completely metrizable spaces are completely Baire
kind: implication
hypotheses: [completely-metrizable]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_complete
---
## Statement

Every [completely metrizable](../properties/completely-metrizable.md)
space is [completely Baire](../properties/completely-baire.md).

## Proof

A complete metric restricts to a complete metric on every closed
subspace. Apply the [Baire category theorem](completely-metrizable-implies-baire.md). $\blacksquare$
