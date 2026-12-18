---
name: Non-compact connected 1-manifolds with nonempty boundary
kind: characterisation
hypotheses: [connected, second-countable, t2, ~compact, locally-half-line, ~locally-one-euclidean]
spaces: [half-open-interval]
status: lean
lean: TopologyByExample.Characterisations.noncompact_connected_oneManifold_with_boundary_not_manifold
---
## Statement

Every [non-compact](../properties/compact.md), [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md) space that is [locally modelled on the half-line](../properties/locally-half-line.md) but not [locally $1$-Euclidean](../properties/locally-one-euclidean.md) is homeomorphic to the [half-open interval](../spaces/half-open-interval/index.md).

## Proof

Because $X$ is not compact it is nonempty. By the [classification of connected 1-manifolds with boundary](connected-one-manifold-with-boundary-characterisation.md), $X$ is homeomorphic to $[0, 1]$, $[0, 1)$, $\mathbb{R}$, or $S^1$. Non-compactness rules out $[0, 1]$ and $S^1$, and failure to be locally $1$-Euclidean rules out $\mathbb{R}$, leaving $X \cong [0, 1)$. $\blacksquare$
