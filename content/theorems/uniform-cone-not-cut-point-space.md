---
name: "A point that does not cut a uniform-height cone"
kind: transfer
operator: uniform-cone
clauses:
  - [~result.cut-point-space]
status: lean
lean: TopologyByExample.UniformCone.not_cutPointSpace
---
## Statement

No [uniform-height cone](../operators/uniform-cone.md) is a
[cut-point space](../properties/cut-point-space.md).

## Proof

If the base is empty the cone consists of the apex alone, whose
complement is connected. Otherwise remove a point at height one.
Each remaining point can still be joined to the apex by a radial
segment, so the complement is connected. $\blacksquare$
