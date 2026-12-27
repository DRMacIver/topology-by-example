---
name: Scattered spaces are completely Baire
kind: implication
hypotheses: [scattered]
conclusion: completely-baire
status: lean
lean: TopologyByExample.CompletelyBaire.of_scattered
---
## Statement

Every [scattered](../properties/scattered.md) space is [completely Baire](../properties/completely-baire.md).

## Proof

Each subspace is scattered and therefore [Baire](scattered-implies-baire.md). $\blacksquare$
