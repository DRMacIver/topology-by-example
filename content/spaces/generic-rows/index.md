---
name: Cofinite rows with a generic point
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.GenericRows.Space
  module: TopologyByExample.Spaces.GenericRows
forms:
  subject: the space of cofinite rows with a generic point
---
## Definition

Let $X$ be the grid $\mathbb N\times\mathbb N$ with one additional
point $p$. Write
$R_i=\{i\}\times\mathbb N$ for the $i$th row. Declare the empty set open.
A nonempty set is open precisely when it contains $p$ and omits only
finitely many points of each $R_i$. Finite intersections preserve both
conditions, as does any union containing a nonempty open set.

## Description

In this [countable](countable.md) [$T_0$](t0.md) space a sequence of
distinct points in one row [converges to every point](frechet-urysohn.md).
The [generic point](has-generic-point.md) makes the space
[strongly Choquet](../../theorems/has-generic-point-implies-strongly-choquet.md).
The [compact sets](results/compact-sets.md) meet only finitely many rows,
so the space is [hemicompact](hemicompact.md) and
[nowhere locally compact](nowhere-locally-compact.md).
