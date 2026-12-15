---
name: Topological manifolds with boundary embed in Euclidean space
kind: implication
hypotheses: [topological-manifold-with-boundary]
conclusion: embeddable-in-euclidean-space
status: lean
lean: TopologyByExample.EuclideanEmbeddable.manifold
---
## Statement

Every [topological manifold with boundary](../properties/topological-manifold-with-boundary.md)
is [embeddable in Euclidean space](../properties/embeddable-in-euclidean-space.md).

## Proof

Let $X$ be such a manifold of dimension $n$. It is
[locally compact](locally-euclidean-half-space-implies-locally-compact.md)
and Hausdorff, hence regular. Second countability gives metrizability
and allows us to choose countably many chart domains covering $X$.
Each embeds in $\mathbb R^n$ by the chart followed by inclusion
of the half-space. Now apply the
[countable cover theorem](countable-open-euclidean-embeddings.md).
The empty space embeds directly. $\blacksquare$
