---
name: Recognising the circle by homogeneity and finite generation of the fundamental group
kind: characterisation
hypotheses: [compact, connected, locally-connected, metrizable, nondegenerate, homogeneous, dim-at-most-one, finitely-generated-fundamental-group]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_fg
---
## Statement

Every nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
with a [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

A compact metric space is normal, second countable, complete and
[Baire](../properties/baire.md). Hence local
connectedness gives [local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Finite generation of the fundamental group now gives
[local real coordinates](homogeneous-dimension-one-fg-fundamental-one-manifold.md).
Apply the [compact connected $1$-manifold classification](compact-connected-one-manifold-characterisation.md).
$\blacksquare$
