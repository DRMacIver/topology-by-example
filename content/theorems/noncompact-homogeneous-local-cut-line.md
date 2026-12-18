---
name: Recognising the real line by a local cut point
kind: general
status: lean
lean: TopologyByExample.PolishSpaces.line_of_homogeneous_local_cut
concerns:
  properties: [homogeneous, locally-connected, completely-metrizable]
  spaces: [real-line]
---
## Statement

Every noncompact connected locally connected
[homogeneous](../properties/homogeneous.md) separable completely metrizable
space with a [local cut point](homogeneous-local-cut-charts.md) is
homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

Noncompactness ensures that the space has more than one point, so
connectedness excludes isolated points. The space is second countable,
Baire and [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
The local cut point gives [local real coordinates](homogeneous-local-cut-charts.md).
Apply the [noncompact connected $1$-manifold classification](noncompact-connected-one-manifold-characterisation.md).
$\blacksquare$
