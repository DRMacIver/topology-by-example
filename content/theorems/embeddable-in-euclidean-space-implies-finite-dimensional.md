---
name: Subspaces of Euclidean spaces have finite covering dimension
kind: implication
hypotheses: [embeddable-in-euclidean-space]
conclusion: finite-dimensional
status: lean
lean: TopologyByExample.EuclideanEmbeddable.finite_dimensional
---
## Statement

Every space [embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md)
is [finite-dimensional](../properties/finite-dimensional.md).

## Proof

A subspace of $\mathbb R^n$ is a second-countable metric space.
Its $2^n$ [rationality patterns](rationality-patterns.md) give a
[finite cover by zero-dimensional subspaces](finite-zero-dimensional-cover.md),
so its covering dimension is finite. $\blacksquare$
