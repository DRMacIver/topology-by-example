---
name: Pathless cones have a closed point
kind: transfer
operator: pathless-cone
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.hasClosedPoint_pathlessCone
---
## Statement

The [pathless cone](../operators/pathless-cone.md) over any space
[has a closed point](../properties/has-closed-point.md).

## Proof

The complement of the apex is open in the pathless cone, so the apex forms a
closed singleton.
