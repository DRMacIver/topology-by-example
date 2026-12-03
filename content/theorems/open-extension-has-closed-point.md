---
name: Open extensions have a closed point
kind: transfer
operator: open-extension
clauses:
  - [result.has-closed-point]
status: lean
lean: TopologyByExample.hasClosedPoint_openExtension
---
## Statement

The [open extension](../operators/open-extension.md) of any space
[has a closed point](../properties/has-closed-point.md).

## Proof

The complement of the adjoined point is the original space, which is open in the
open extension, so the singleton of the adjoined point is closed.
