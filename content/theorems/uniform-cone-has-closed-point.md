---
name: Uniform-height cones have a closed point
kind: transfer
operator: uniform-cone
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.hasClosedPoint_uniformCone
---
## Statement

The [uniform-height cone](../operators/uniform-cone.md) over any space
[has a closed point](../properties/has-closed-point.md).

## Proof

The complement of the apex is the open cylinder $X \times (0, 1]$, so the apex
forms a closed singleton.
