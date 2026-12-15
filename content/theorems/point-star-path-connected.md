---
name: Path connectedness of a star of pointed copies
kind: transfer
operator: point-star
clauses:
  - [~arg1.path-connected, result.path-connected]
lean_proof: "fun h ↦ by let := h; exact ⟨TopologyByExample.PointStar.pathConnected.joined⟩"
status: lean
lean: TopologyByExample.PointStar.pathConnected
---
## Statement

If $X$ is [path connected](../properties/path-connected.md) then so is
its [star of pointed copies](../operators/point-star.md).

## Proof

In each branch, join the marked point to any other point by a path.
The hub is joined to that marked point by a path taking the value of
the hub until the last instant. This path is continuous because every
open set containing the marked point contains the hub. Thus every
point is joined to the hub. $\blacksquare$
