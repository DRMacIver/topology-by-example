---
name: Recognising the circle by homogeneity and countable dispersion
kind: characterisation
hypotheses: [compact, connected, metrizable, nondegenerate, homogeneous, has-countable-dispersion-set]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_dispersion
---
## Statement

Every nondegenerate compact connected metrizable
[homogeneous](../properties/homogeneous.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

The space itself is a nondegenerate continuum. It is second countable and
Baire, so homogeneity and the countable dispersion set give
[local connectedness](homogeneous-baire-cds-not-punctiform-implies-locally-connected.md).
No point is isolated by connectedness. The space is completely metrizable
and hence [locally $1$-Euclidean](homogeneous-dispersion-one-manifold.md)
under these hypotheses. The [compact connected $1$-manifold classification](compact-connected-one-manifold-characterisation.md)
identifies it with the circle. $\blacksquare$
