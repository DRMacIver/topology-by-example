---
name: "Homogeneous Peano continua of dimension one with vanishing Euler characteristic"
kind: characterisation
hypotheses: [compact, connected, locally-connected, metrizable, nondegenerate, homogeneous, dim-at-most-one, euler-characteristic-zero]
spaces: [circle]
status: lean
lean: TopologyByExample.PolishSpaces.circle_of_homogeneous_euler
---
## Statement

Every nondegenerate compact connected locally connected metrizable
homogeneous space of covering dimension at most one with
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is homeomorphic to the [circle](../spaces/circle/index.md).

## Proof

Compact metrizability gives normality, second countability, a complete
metric and the Baire property. The space is therefore
[locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
Apply the [Euler characteristic criterion](homogeneous-euler-baire-circle-characterisation.md). $\blacksquare$
