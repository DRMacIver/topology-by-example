---
name: Čech-complete spaces are of countable type
kind: implication
hypotheses: [cech-complete]
conclusion: countable-type
status: lean
lean: TopologyByExample.CountableTypeSpace.of_cechComplete
---
## Statement

Every [Čech-complete](../properties/cech-complete.md) space is
[of countable type](../properties/countable-type.md).

## Proof

Realise the space as a $G_\delta$ subspace of a compact Hausdorff space.
The latter is regular and [of countable type](compact-implies-countable-type.md).
Apply the [$G_\delta$ subspace theorem](countable-type-gdelta-subspaces.md). $\blacksquare$
