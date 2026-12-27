---
name: "Completely Baire first countable $T_0$ Δ-spaces are scattered"
kind: implication
hypotheses: [t0, first-countable, delta-set-space, completely-baire]
conclusion: scattered
status: lean
lean: TopologyByExample.DeltaSetSpace.scattered_of_completelyBaire
---
## Statement

A [completely Baire](../properties/completely-baire.md)
[first countable](../properties/first-countable.md)
[$T_0$](../properties/t0.md) [Δ-space](../properties/delta-set-space.md)
is [scattered](../properties/scattered.md).

## Proof

Each nonempty closed subspace is Baire and therefore of
second category. It has [countable π-character](first-countable-implies-countable-pi-character.md)
and [inherits the Δ condition](delta-set-space-continuous-injections.md).
Hence it has an [isolated point](delta-set-space-second-category-countable-pi-character-t0-imply-isolated.md).
Apply the [closed subspace test](scattered-closed-test.md). $\blacksquare$
