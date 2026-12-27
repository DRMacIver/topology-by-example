---
name: "Local σ-compactness in closed subspaces"
kind: general
concerns: {properties: [locally-sigma-compact, sigma-compact]}
status: lean
lean: TopologyByExample.LocallySigmaCompactSpace.of_closedEmbedding
---
## Statement

If $X$ is [locally σ-compact](../properties/locally-sigma-compact.md), then every closed subspace of $X$
is [locally σ-compact](../properties/locally-sigma-compact.md).

## Proof

Intersect each compact piece of a σ-compact neighbourhood with the
closed subspace. These intersections are compact and their countable
union is a neighbourhood in the subspace. $\blacksquare$
