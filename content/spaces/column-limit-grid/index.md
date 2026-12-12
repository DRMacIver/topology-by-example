---
name: Column-limit grid
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.ColumnLimitGrid
  module: TopologyByExample.Spaces.ColumnLimitProfile
forms:
  subject: the column-limit grid
---
## Definition

Start with $G=\mathbb N\times\mathbb N$ and write $C_n=\{n\}\times\mathbb N$.
Adjoin a point $z_n$ for each column $C_n$, and one further point $c$.
A subset $U$ of the resulting space $X$ is open if

- whenever $c\in U$, the set $G\setminus U$ is finite, and
- whenever $z_n\in U$, the set $C_n\setminus U$ is finite.

These conditions pass to arbitrary unions and finite intersections. Every
point of $G$ is isolated.

## Description

The space is [countable](countable.md), [first countable](first-countable.md)
and [T₁](t1.md). Each column [converges both to its own limit and to $c$](unique-sequential-limits.md).
The column limits prevent [compactness](compact.md), yet the space has a
[basis of compact open sets](compact-open-basis.md). Hence it is
[locally compact](../../theorems/compact-open-basis-implies-locally-compact.md)
and therefore [core-compact](../../theorems/locally-compact-implies-core-compact.md).

Its [one-point compactification](../opc-column-limit-grid/index.md)
[fails to be core-compact](../opc-column-limit-grid/core-compact.md).
