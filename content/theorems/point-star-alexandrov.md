---
name: The Alexandrov property in stars of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.alexandrov, result.alexandrov]
status: lean
lean: TopologyByExample.PointStar.alexandrov
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.alexandrov"
---
## Statement

If $X$ is [Alexandrov](../properties/alexandrov.md), so is its
[star of pointed copies](../operators/point-star.md).

## Proof

An arbitrary intersection of open sets has open trace on each
branch, since each branch is Alexandrov. If a marked point belongs
to the intersection, each set in the family contains the hub,
so the intersection is open. $\blacksquare$
