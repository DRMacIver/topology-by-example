---
name: Connected homogeneous locally orderable spaces with a nonconstant path
kind: characterisation
hypotheses: [locally-orderable, unique-sequential-limits, connected, homogeneous, ~totally-path-disconnected]
spaces: [real-line, circle, long-line, open-long-ray]
status: lean
lean: TopologyByExample.OrderedRecognition.homogeneousClassification
---
## Statement

A [connected](../properties/connected.md),
[homogeneous](../properties/homogeneous.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [nonconstant path](../properties/totally-path-disconnected.md)
is homeomorphic to the [real line](../spaces/real-line/index.md), the
[circle](../spaces/circle/index.md), the [long line](../spaces/long-line/index.md)
or the [open long ray](../spaces/open-long-ray/index.md).

## Proof

The space has [real charts](homogeneous-locally-orderable-path-implies-locally-one-euclidean.md),
so it is first countable and therefore
[Hausdorff](first-countable-unique-sequential-limits-implies-t2.md).
In the separable case it is
[second countable](connected-separable-half-line-charts-imply-second-countable.md),
so the [classification of connected one-manifolds](connected-one-manifold-characterisation.md)
gives the real line or the circle. Otherwise countable compactness gives
the [long line](long-line-characterisation.md) and its failure gives the
[open long ray](open-long-ray-characterisation.md). $\blacksquare$
