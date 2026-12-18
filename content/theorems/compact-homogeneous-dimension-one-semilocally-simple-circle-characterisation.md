---
name: Recognising the circle by homogeneity and semilocal simple connectedness
kind: characterisation
hypotheses: [compact, connected, locally-connected, metrizable, nondegenerate, homogeneous, dim-at-most-one, semilocally-simply-connected]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_semiSimple
---
## Statement

Every nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
that is [semilocally simply connected](../properties/semilocally-simply-connected.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Every compact metric space is complete, so local connectedness gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
The [fundamental group is finitely generated](compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md),
which [characterises the circle](compact-homogeneous-dimension-one-fg-fundamental-circle-characterisation.md)
under the remaining hypotheses. $\blacksquare$
