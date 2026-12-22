---
name: A star of pointed copies of a countable space
kind: transfer
operator: point-star
clauses:
  - [~arg1.countable, result.countable]
status: lean
lean: TopologyByExample.PointStar.countable
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.countable"
---
## Statement

If $X$ is [countable](../properties/countable.md), so is its
[star of pointed copies](../operators/point-star.md).

## Proof

Apart from the hub, each point is specified by a branch index
$(n,p)\in\mathbb N\times X$ and a point of $X$. The product
$\mathbb N\times X\times X$ is countable. $\blacksquare$
