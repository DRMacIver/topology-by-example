---
name: Uniform-height cones over Hausdorff spaces are arc connected
kind: transfer
operator: uniform-cone
clauses:
- - ~arg1.t2
  - result.arc-connected
lean_proof: fun h ↦ by let := h; exact TopologyByExample.UniformCone.arcConnectedSpace
lean: TopologyByExample.UniformCone.arcConnectedSpace
status: lean
---
## Statement

The uniform-height cone over a Hausdorff space is arc connected.

## Proof

The cone is [Hausdorff](uniform-cone-t2.md) and [path connected](uniform-cone-path-connected.md). Every path between distinct points in a Hausdorff space contains an arc joining its endpoints. $\blacksquare$
