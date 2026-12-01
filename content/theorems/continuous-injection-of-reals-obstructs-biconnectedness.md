---
name: A continuous injection of the real line obstructs biconnectedness
kind: general
concerns: {properties: [biconnected]}
status: lean
lean: TopologyByExample.not_biconnected_of_continuous_injective_real
---
## Statement

A space admitting a continuous injective map from the real line is not
[biconnected](../properties/biconnected.md).

## Proof

Restrict the map to the unit interval. This gives an injective path, which
[cannot exist in a biconnected space](disjoint-connected-subsets-of-biconnected.md):
the images of two disjoint nondegenerate closed subintervals would be disjoint
connected subsets, each containing more than one point. $\blacksquare$
