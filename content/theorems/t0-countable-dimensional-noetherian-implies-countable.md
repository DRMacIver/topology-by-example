---
name: Countable-dimensional Noetherian T₀ spaces are countable
kind: implication
hypotheses: [t0, countable-dimensional, noetherian]
conclusion: countable
status: lean
lean: TopologyByExample.countable_of_countableDimensional_noetherian
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md)
[Noetherian](../properties/noetherian.md) [T₀](../properties/t0.md) space is
[countable](../properties/countable.md).

## Proof

Write the space as a countable union of zero-dimensional subspaces.
Each is T₀, so clopen sets separate distinct points and the subspace is Hausdorff.
Every subset of a Noetherian space is compact. Thus every subset of each
Hausdorff piece is closed in that piece, making the piece discrete and hence
finite by compactness. The union is countable. $\blacksquare$
