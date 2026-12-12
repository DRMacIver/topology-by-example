---
name: Totally path disconnected countable dense homogeneous Polish spaces are punctiform
kind: implication
hypotheses: [completely-metrizable, separable, countable-dense-homogeneous, totally-path-disconnected]
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_tpd
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md)
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
[separable](../properties/separable.md)
[completely metrizable](../properties/completely-metrizable.md) space is
[punctiform](../properties/punctiform.md).

## Proof

Each [orbit](cdh-orbit-decomposition.md) under the homeomorphism group is
clopen, homogeneous and countable dense homogeneous. It is again Polish and
totally path disconnected. If an orbit contained a nondegenerate compact connected
set, it would be [locally connected](homogeneous-cdh-baire-not-punctiform-implies-locally-connected.md)
and hence [locally path connected](completely-metrizable-locally-connected-implies-locally-path-connected.md).
It would then be discrete, a contradiction. Every nonempty connected set lies
in one orbit since the orbits are clopen. $\blacksquare$
