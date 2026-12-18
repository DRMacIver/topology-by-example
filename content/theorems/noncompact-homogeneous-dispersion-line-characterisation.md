---
name: Recognising the real line by homogeneity and countable dispersion
kind: characterisation
hypotheses: [completely-metrizable, connected, locally-connected, homogeneous, has-countable-dispersion-set, ~compact]
spaces: [real-line]
status: lean
lean: TopologyByExample.PolishSpaces.line_of_homogeneous_dispersion
---
## Statement

Every noncompact connected locally connected completely metrizable
[homogeneous](../properties/homogeneous.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

Noncompactness excludes singletons and the empty space, so connectedness
precludes isolated points. The countable dispersion set gives
[separability](locally-connected-dispersion-no-isolated-implies-separable.md)
and [local real coordinates](homogeneous-dispersion-one-manifold.md).
Since a separable metric space is second countable, the
[noncompact connected $1$-manifold classification](noncompact-connected-one-manifold-characterisation.md)
gives the result. $\blacksquare$
