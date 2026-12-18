---
name: Classification of connected 1-manifolds
kind: characterisation
hypotheses: [connected, second-countable, t2, locally-one-euclidean, ~empty-space-property]
spaces: [real-line, circle]
status: lean
lean: TopologyByExample.Characterisations.connected_oneManifold
---
## Statement

Every nonempty [connected](../properties/connected.md), [second-countable](../properties/second-countable.md), [Hausdorff](../properties/t2.md), [locally $1$-Euclidean](../properties/locally-one-euclidean.md) space is homeomorphic to the [real line](../spaces/real-line/index.md) or the [circle](../spaces/circle/index.md).

## Proof

Every locally $1$-Euclidean space is [locally modelled on the half-line](locally-one-euclidean-implies-locally-half-line.md), so by the [classification of connected 1-manifolds with boundary](connected-one-manifold-with-boundary-characterisation.md), $X$ is homeomorphic to $[0, 1]$, $[0, 1)$, $\mathbb{R}$, or $S^1$. Neither $[0, 1]$ nor $[0, 1)$ is locally $1$-Euclidean (removing the endpoint $0$ from any small connected neighbourhood of $0$ leaves it connected, whereas removing a point from any open interval in $\mathbb{R}$ disconnects it), so $X$ must be homeomorphic to $\mathbb{R}$ or $S^1$. $\blacksquare$
