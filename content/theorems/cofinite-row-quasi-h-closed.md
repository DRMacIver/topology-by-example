---
name: Cofinite row extensions of nonempty spaces are quasi-H-closed
kind: transfer
operator: cofinite-row
conditions: [arg1.nonempty]
clauses:
  - [result.quasi-h-closed]
status: lean
lean: TopologyByExample.CofiniteRow.quasiHClosed
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of a nonempty space is
[quasi-H-closed](../properties/quasi-h-closed.md).

## Proof

Given an open cover, choose a member at an original point, possible since the base is nonempty.
It contains all but finitely many added points.
Choose one more cover member for each missing added point.
The resulting finite family covers the dense row, so its union is dense.
Apply the [dense union criterion](quasi-h-closed-dense-union.md). $\blacksquare$
