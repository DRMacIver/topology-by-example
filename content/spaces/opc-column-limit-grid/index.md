---
name: One-point compactification of the column-limit grid
aliases: []
construction:
  operator: one-point-compactification
  args: [column-limit-grid]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.ColumnLimitGrid.nontrivial_onePoint}
lean:
  type: OnePoint TopologyByExample.ColumnLimitGrid
  module: TopologyByExample.Spaces.ColumnLimitProfile
forms:
  subject: the one-point compactification of the column-limit grid
---
## Definition

Let $X$ be the [column-limit grid](../column-limit-grid/index.md), with
column limits $z_n$ and cofinite limit $c$. Its
[one-point compactification](../../operators/one-point-compactification.md)
is $X^*=X\cup\{\infty\}$. The open sets are the open sets of $X$ and the
sets $X^*\setminus K$ for closed compact subsets $K$ of $X$.

## Description

This space is [compact](../../theorems/one-point-compactification-compact.md),
[countable](../../theorems/one-point-compactification-countable.md) and
[T₁](../../theorems/one-point-compactification-t1.md).
It is [not core-compact](core-compact.md) because every open neighbourhood
of infinity contains an infinite diagonal that is closed and discrete in
$X^*\setminus\{c\}$.
