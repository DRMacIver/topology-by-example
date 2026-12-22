---
name: Scattered stars of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.scattered, result.scattered]
status: lean
lean: TopologyByExample.PointStar.scattered
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.scattered"
---
## Statement

If $X$ is [scattered](../properties/scattered.md), so is its
[star of pointed copies](../operators/point-star.md).

## Proof

In any subset containing the hub, the hub is isolated. Otherwise,
given a nonempty subset, choose a branch meeting it and a point
isolated in its trace there. An open set of the branch isolating
that point becomes open in the star on adjoining the hub, and
still isolates the same point. $\blacksquare$
