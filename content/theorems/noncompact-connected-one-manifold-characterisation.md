---
name: Non-compact connected 1-manifolds
kind: characterisation
hypotheses: [connected, second-countable, t2, ~compact, locally-one-euclidean]
spaces: [real-line]
status: lean
lean: TopologyByExample.Characterisations.noncompact_connected_oneManifold
---
## Statement

Every [non-compact](../properties/compact.md), [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [locally $1$-Euclidean](../properties/locally-one-euclidean.md) space is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

Because $X$ is not compact it is nonempty. By the [classification of connected 1-manifolds](connected-one-manifold-characterisation.md), $X$ is homeomorphic to $\mathbb{R}$ or $S^1$. Since $S^1$ is compact, $X \cong \mathbb{R}$. $\blacksquare$
