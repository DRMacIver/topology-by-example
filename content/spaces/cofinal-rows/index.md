---
name: Cofinal row topology
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinalRows.Point
  module: TopologyByExample.Spaces.CofinalRows
forms:
  subject: the cofinal row space
---
## Definition

On $\mathbb{N}\times\mathbb{Z}$, call $\{n\}\times\mathbb{Z}$ the $n$th row.
A set is open if it is empty or contains all the rows from some index onward.

## Description

Every nonempty open set contains a whole row, whereas
[no compact set does](compact.md). The freedom to interchange points within
an open set gives [strong local homogeneity](strongly-locally-homogeneous.md).
Two such interchanges suffice to show that [composition fails to be continuous
in the compact-open topology](compact-open-homeo-group.md).
