---
name: "Recognising the real line by contractibility, homogeneity and dispersion"
kind: characterisation
hypotheses: [completely-metrizable, separable, contractible, homogeneous, has-countable-dispersion-set, nondegenerate]
spaces: [real-line]
status: lean
lean: TopologyByExample.PolishSpaces.line_of_contractible_dispersion
---
## Statement

A nondegenerate contractible homogeneous [Polish space](../properties/polish.md) with a
[countable dispersion set](../properties/has-countable-dispersion-set.md)
is homeomorphic to the [real line](../spaces/real-line/index.md).

## Proof

A contraction gives paths between every two points. The image of a path
with distinct endpoints is a nondegenerate compact continuum, so the space
is not punctiform. It is second countable and Baire, and therefore
[locally connected](homogeneous-baire-cds-not-punctiform-implies-locally-connected.md)
by homogeneity and the dispersion hypothesis. In the compact case the
space would be a [circle](compact-homogeneous-dispersion-circle-characterisation.md),
which [is not contractible](../spaces/circle/contractible.md).
The [noncompact case](noncompact-homogeneous-dispersion-line-characterisation.md)
gives the real line. $\blacksquare$
