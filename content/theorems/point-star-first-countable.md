---
name: First countability of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.first-countable, result.first-countable]
status: lean
lean: TopologyByExample.PointStar.firstCountable
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.firstCountable"
---
## Statement

If $X$ is [first countable](../properties/first-countable.md), so is its
[star of pointed copies](../operators/point-star.md).

## Proof

At a point on a branch take a countable open neighbourhood basis in that
branch. Adjoin the hub to each member containing the mark and leave the
others unchanged. The resulting sets are open in the star. Given any open
neighbourhood of the point, its trace contains a basis member. If that
member contains the mark, the neighbourhood already contains the hub.
Thus the new sets form a basis. At the hub its singleton suffices. $\blacksquare$
