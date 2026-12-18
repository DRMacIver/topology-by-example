---
name: Compact connected 1-manifolds with nonempty boundary
kind: characterisation
hypotheses: [compact, connected, second-countable, t2, locally-half-line, ~locally-one-euclidean]
spaces: [unit-interval]
status: lean
lean: TopologyByExample.Characterisations.compact_connected_oneManifold_with_boundary_not_manifold
---
## Statement

Every [compact](../properties/compact.md), [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md) space that is [locally modelled on the half-line](../properties/locally-half-line.md) but not [locally $1$-Euclidean](../properties/locally-one-euclidean.md) is homeomorphic to the [unit interval](../spaces/unit-interval/index.md).

## Proof

Because $X$ is not locally $1$-Euclidean, it is nonempty (the empty space is vacuously locally $1$-Euclidean). By the [classification of connected 1-manifolds with boundary](connected-one-manifold-with-boundary-characterisation.md), $X$ is homeomorphic to $[0, 1]$, $[0, 1)$, $\mathbb{R}$, or $S^1$. Compactness rules out $[0, 1)$ and $\mathbb{R}$, and failure to be locally $1$-Euclidean rules out $S^1$, leaving $X \cong [0, 1]$. $\blacksquare$
