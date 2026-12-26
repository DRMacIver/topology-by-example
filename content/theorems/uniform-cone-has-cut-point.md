---
name: "The apex over a disconnected space"
kind: transfer
operator: uniform-cone
clauses:
  - [arg1.connected, result.has-cut-point]
status: lean
lean: TopologyByExample.UniformCone.hasCutPoint
lean_proof: "(Classical.em (PreconnectedSpace X)).imp_right TopologyByExample.UniformCone.hasCutPoint"
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) on a
[disconnected](../properties/connected.md) space has a
[cut point](../properties/has-cut-point.md).

## Proof

Two radial segments through the apex join any two points of the cone.
Removing the apex leaves the positive cylinder. Its projection onto the
base is continuous and onto, so the cylinder must be disconnected. $\blacksquare$
