---
name: Every cofinite row extension is separable
kind: transfer
operator: cofinite-row
clauses:
  - [result.separable]
status: lean
lean: TopologyByExample.CofiniteRow.separable
---
## Statement

The [cofinite row extension](../operators/cofinite-row.md) of any space
is [separable](../properties/separable.md).

## Proof

Every open set meeting the original space contains a tail of the row.
Thus the row is a countable dense set. $\blacksquare$
