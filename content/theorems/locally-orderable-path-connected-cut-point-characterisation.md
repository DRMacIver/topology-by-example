---
name: Locally orderable path connected spaces with a cut point and unique sequential limits
kind: characterisation
hypotheses: [locally-orderable, unique-sequential-limits, path-connected, has-cut-point]
spaces: [unit-interval, half-open-interval, real-line, long-ray, long-line, open-long-ray]
status: lean
lean: TopologyByExample.OrderedRecognition.cutClassification
---
## Statement

A [path connected](../properties/path-connected.md),
[locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [cut point](../properties/has-cut-point.md) is homeomorphic to
one of the [unit interval](../spaces/unit-interval/index.md),
[half-open interval](../spaces/half-open-interval/index.md),
[real line](../spaces/real-line/index.md), [long ray](../spaces/long-ray/index.md),
[long line](../spaces/long-line/index.md) or
[open long ray](../spaces/open-long-ray/index.md).

## Proof

The space is [locally path connected](locally-orderable-path-connected-cut-point-implies-locally-path-connected.md).
It has at least two points and no isolated point, so there are
[half-line charts](locally-orderable-locally-path-connected-not-has-isolated-point-implies-locally-half-line.md).
These give first countability, hence
[Hausdorffness](first-countable-unique-sequential-limits-implies-t2.md).

In the separable case we have
[second countability](connected-separable-half-line-charts-imply-second-countable.md).
The [classification of connected one-manifolds with boundary](connected-one-manifold-with-boundary-characterisation.md)
then gives the first three possibilities, since a circle has no cut
point. In the nonseparable case a boundary point gives the
[long ray](long-ray-characterisation.md). Without boundary the space
is the [long line](long-line-characterisation.md) or the
[open long ray](open-long-ray-characterisation.md) according as it is
countably compact or not. $\blacksquare$
