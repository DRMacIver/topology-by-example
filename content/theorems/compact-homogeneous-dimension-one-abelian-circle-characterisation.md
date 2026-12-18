---
name: Recognising the circle by homogeneity and an abelian fundamental group
kind: characterisation
hypotheses: [compact, connected, locally-connected, metrizable, nondegenerate, homogeneous, dim-at-most-one, abelian-fundamental-group]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_abelian
---
## Statement

Every nondegenerate compact connected locally connected metrizable
[homogeneous](../properties/homogeneous.md) space of
[covering dimension at most one](../properties/dim-at-most-one.md)
with [abelian fundamental group](../properties/abelian-fundamental-group.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Compact metrizability gives normality, second countability, a complete metric
and the [Baire property](../properties/baire.md).
Local connectedness therefore gives
[local path connectedness](completely-metrizable-locally-connected-implies-locally-path-connected.md).
The abelian fundamental group yields
[local real coordinates](homogeneous-dimension-one-abelian-one-manifold.md),
so the [compact connected $1$-manifold classification](compact-connected-one-manifold-characterisation.md)
applies. $\blacksquare$
