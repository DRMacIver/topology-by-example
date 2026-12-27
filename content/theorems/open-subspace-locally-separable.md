---
name: "Local separability in open subspaces"
kind: general
concerns: {properties: [locally-separable, separable]}
status: lean
lean: TopologyByExample.LocallySeparableSpace.of_openEmbedding
---
## Statement

If $X$ is [locally separable](../properties/locally-separable.md), then every open subspace of $X$
is [locally separable](../properties/locally-separable.md).

## Proof

Intersect a separable neighbourhood with the open subspace. This
intersection is open in the neighbourhood, so the trace of a countable
dense set is dense in the intersection. $\blacksquare$
