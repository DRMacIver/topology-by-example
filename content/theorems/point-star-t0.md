---
name: The $T_0$ property in stars of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.t0, result.t0]
status: lean
lean: TopologyByExample.PointStar.t0
lean_proof: "fun h ↦ by let := h; exact TopologyByExample.PointStar.t0"
---
## Statement

The [star of pointed copies](../operators/point-star.md) of a
[$T_0$ space](../properties/t0.md) is $T_0$.

## Proof

The singleton of the hub distinguishes it from every other point.
A branch together with the hub is open and misses all other branches.
For two distinct points on the same branch, take an open set on the
branch containing just one of them and adjoin the hub. The resulting
set is open in the star and still distinguishes the two points. $\blacksquare$
