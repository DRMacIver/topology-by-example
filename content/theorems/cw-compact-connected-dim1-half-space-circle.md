---
name: Finite graphs with half-space charts and no cut points
kind: characterisation
hypotheses: [cw-complex, compact, dim-at-most-one, connected, ~subsingleton, ~has-cut-point, locally-euclidean-half-space]
spaces: [circle]
status: lean
lean: TopologyByExample.FiniteGraphProfile.circle
---
## Statement

Let $X$ be a [compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [at least two points](../properties/subsingleton.md) and
[no cut point](../properties/has-cut-point.md). If $X$ is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md),
then $X$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Write $X$ as a [finite graph](cw-compact-dim1-implies-finitely-many-orbits.md).
It has an edge since it is connected and has at least two points.
An interior point of that edge has an open interval neighbourhood,
so it has a one-dimensional half-space chart. By
[uniqueness and constancy of the chart dimension](locally-euclidean-half-space-connected-implies-locally-n-euclidean-half-space.md)
the whole graph is locally modelled on the closed half-line.

As a CW-complex, $X$ is Hausdorff. Compactness and the half-space charts
make it [second-countable](locally-euclidean-half-space-lindelof-implies-second-countable.md).
If some point had no real-line
chart, the [classification with boundary](compact-connected-one-manifold-with-boundary-not-manifold-characterisation.md)
would give $X\cong[0,1]$. The midpoint of this interval is a cut point.
Hence $X$ is a [compact connected one-manifold](compact-connected-one-manifold-characterisation.md)
without boundary, and so is a circle. $\blacksquare$
