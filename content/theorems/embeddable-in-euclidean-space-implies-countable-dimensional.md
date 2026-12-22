---
name: 'Subspaces of Euclidean spaces are countable-dimensional'
kind: implication
hypotheses: [embeddable-in-euclidean-space]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.EuclideanEmbeddable.countableDimensional
---
## Statement

Every space [embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

The [real line](embeddable-in-real-line-implies-countable-dimensional.md)
is the union of two zero-dimensional subspaces, the rational and irrational
points. [Finite products](product-countable-dimensional-preserves.md)
preserve countable dimension, and $\mathbb R^0$ is itself zero-dimensional.
Intersecting a countable cover of $\mathbb R^n$ by zero-dimensional
subspaces with the embedded copy gives the required cover, since
clopen bases restrict to subspaces. $\blacksquare$
