---
name: "Completely Baire first countable Q-spaces are scattered"
kind: implication
hypotheses: [first-countable, completely-baire, every-subset-gdelta]
conclusion: scattered
status: lean
lean: TopologyByExample.CompletelyBaire.scattered_of_everySubsetGDelta
---
## Statement

A [completely Baire](../properties/completely-baire.md)
[first countable](../properties/first-countable.md) space in which
[every subset is a $G_\delta$](../properties/every-subset-gdelta.md)
is [scattered](../properties/scattered.md).

## Proof

Each nonempty closed subspace has
[countable π-character](first-countable-implies-countable-pi-character.md).
It is Baire and hence [Volterra](baire-implies-volterra.md).
The $G_\delta$ condition is hereditary, so there is an
[isolated point](every-subset-gdelta-countable-pi-character-weakly-volterra-imply-isolated.md).
Apply the [closed subspace test](scattered-closed-test.md). $\blacksquare$
