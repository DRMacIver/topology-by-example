---
name: Every convergently strongly Choquet space is completely Baire
kind: implication
hypotheses: [convergently-strongly-choquet]
conclusion: completely-baire
status: lean
lean: TopologyByExample.ConvergentlyStronglyChoquetSpace.completelyBaire
---
## Statement

Every [convergently strongly Choquet](../properties/convergently-strongly-choquet.md) space is [completely Baire](../properties/completely-baire.md).

## Proof

Each [closed subspace](convergent-choquet-subspaces.md) inherits a convergent strategy. It is therefore [strongly Choquet](convergently-strongly-choquet-implies-strongly-choquet.md) and hence [Baire](strongly-choquet-implies-baire.md). $\blacksquare$
