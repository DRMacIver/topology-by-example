---
name: A continuous injection of the real line obstructs biconnectedness
kind: general
concerns: {properties: [biconnected]}
status: lean
lean: TopologyByExample.not_biconnected_of_continuous_injective_real
---
## Statement

A space admitting a continuous injective map from $\mathbb{R}$ is not [biconnected](../properties/biconnected.md).

## Proof

Let $f : \mathbb{R} \to X$ be a continuous injection. The images $f([0, 1/3])$ and $f([2/3, 1])$ are disjoint (by injectivity of $f$), connected (as continuous images of intervals), and each has at least two points (again by injectivity). By the [disjoint-subset criterion for biconnectedness](disjoint-connected-subsets-of-biconnected.md), $X$ is not biconnected. $\blacksquare$
