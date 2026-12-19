---
name: "Circle recognition from Euler characteristic zero in weak Hausdorff spaces of dimension at most one without cut points"
kind: characterisation
hypotheses: [nondegenerate, connected, locally-path-connected, weak-hausdorff, dim-at-most-one, euler-characteristic-zero, ~has-cut-point]
spaces: [circle]
status: lean
lean: TopologyByExample.GraphRecognition.weak_euler_circle
---
## Statement

Let $X$ be [nondegenerate](../properties/nondegenerate.md),
[connected](../properties/connected.md) and
[locally path connected](../properties/locally-path-connected.md)
with no [cut point](../properties/has-cut-point.md).
Suppose $X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md).

If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then $X$ is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

This is the case of Euler characteristic zero in
[circle recognition without Hausdorff separation](finite-graph-circle-recognition.md). $\blacksquare$
