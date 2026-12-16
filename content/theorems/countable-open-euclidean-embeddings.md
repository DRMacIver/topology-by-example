---
name: Euclidean embeddings from countable open covers of bounded dimension
kind: general
concerns: {properties: [embeddable-in-euclidean-space, second-countable, metrizable]}
status: lean
lean: TopologyByExample.EuclideanEmbeddable.countable_cover
---
## Statement

Suppose a second-countable metric space $X$ admits a countable
open cover $(U_i)$ such that each $U_i$ embeds into the same
$\mathbb R^n$. Then $X$ is
[embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md).

## Proof

Each $U_i$ is covered by $2^n$ zero-dimensional subspaces via
[rationality patterns](rationality-patterns.md). By
[combining these covers](zero-dimensional-chart-cover.md) we
obtain a cover of $X$ by $2^n$ zero-dimensional subspaces $D_j$.

For each $D_j$ choose a
[countable disjoint open refinement](zero-dimensional-disjoint-neighbourhoods.md)
of $(U_i)$ covering $D_j$. Its members embed in $\mathbb R^n$,
so [their union](disjoint-open-euclidean-embeddings.md) embeds
in a Euclidean space. These unions give a
[finite open cover by Euclidean subspaces](finite-open-euclidean-embeddings.md).
Since $X$ is normal and $T_1$, the result follows. $\blacksquare$
