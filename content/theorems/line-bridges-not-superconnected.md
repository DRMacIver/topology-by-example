---
name: 'Adding a line bridge rules out superconnectedness'
kind: general
concerns:
  properties: [superconnected]
status: lean
lean: TopologyByExample.LineBridges.Rows.not_superconnected
---
## Statement

A Hausdorff space enlarged by a nonempty family of rows of
[line bridges](line-bridges-constant.md) is never
[superconnected](../properties/superconnected.md).

## Proof

Take three open intervals with disjoint compact closures in one
of the original real charts. Their images have disjoint closures
in the Hausdorff old space. A bridge can be in the closure of an
old set only if at least one of its marks belongs to the old
closure. Otherwise the union of old neighbourhoods avoiding the
set, together with the bridge, gives a neighbourhood missing it.
Two marks cannot meet all three of our disjoint old closures.
Thus the three open sets have no common point in their closures
in the enlarged space. $\blacksquare$
