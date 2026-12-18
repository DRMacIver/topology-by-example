---
name: Compact connected 1-manifolds
kind: characterisation
hypotheses: [compact, connected, second-countable, t2, locally-one-euclidean, ~empty-space-property]
spaces: [circle]
status: lean
lean: TopologyByExample.Characterisations.compact_connected_oneManifold
---
## Statement

Every nonempty [compact](../properties/compact.md), [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [locally $1$-Euclidean](../properties/locally-one-euclidean.md) space is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

By the [classification of connected 1-manifolds](connected-one-manifold-characterisation.md), $X$ is homeomorphic to $\mathbb{R}$ or $S^1$. Since $\mathbb{R}$ is not compact, $X \cong S^1$. $\blacksquare$
