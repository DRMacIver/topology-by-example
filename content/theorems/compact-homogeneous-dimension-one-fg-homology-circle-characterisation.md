---
name: Recognising the circle by homogeneity and finite generation of homology
kind: characterisation
hypotheses: [compact, connected, locally-connected, metrizable, nondegenerate, homogeneous, dim-at-most-one, finitely-generated-homology]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_fg_homology
---
## Statement

Every nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [finitely generated total homology](../properties/finitely-generated-homology.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

A compact metric space is normal, second countable, complete and
[Baire](../properties/baire.md). Hence local
connectedness gives [local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
The homology assumption gives [local real coordinates](homogeneous-dimension-one-fg-homology-one-manifold.md),
so the [compact connected $1$-manifold classification](compact-connected-one-manifold-characterisation.md)
applies. $\blacksquare$
