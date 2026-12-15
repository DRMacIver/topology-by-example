---
name: 'Lindelöf spaces with Euclidean half-space charts are countable-dimensional'
kind: implication
hypotheses: [locally-euclidean-half-space, lindelof]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.LocalModels.countableDimensional_of_half
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space that is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Choose countably many chart domains covering the space. Each
embeds into some $\mathbb R^n$ and so is
[countable-dimensional](embeddable-in-euclidean-space-implies-countable-dimensional.md).
Their [countable union](countable-dimensional-from-countable-cover.md)
is countable-dimensional as well. $\blacksquare$
