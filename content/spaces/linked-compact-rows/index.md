---
name: Linked compact rows
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LinkedCompactRows
  module: TopologyByExample.Spaces.LinkedCompactRows
forms:
  subject: the space of linked compact rows
---
## Definition

For each $n\in\mathbb N$ take a point $p_n$ and a row
$D_n=\{d_{n,r}:r\in\mathbb R\}$, all points distinct. The points
of $D_n$ are isolated. A set $U$ is open if whenever $p_n\in U$,

* $D_n\setminus U$ is finite, and
* $D_{n+1}\setminus U$ is countable.

These conditions pass to arbitrary unions by taking a member containing
the given $p_n$. For a finite intersection take the union of the
exceptional sets.

## Description

Each $p_n$ makes its own row compact and is also in the closure of
the next row. Two adjacent rows with their poles give a compact
neighbourhood of $p_n$, so the space is
[σ-locally compact](sigma-locally-compact.md).
Yet it is [not of pointwise countable type](pointwise-countable-type.md).
Any compact set of countable character containing $p_0$ would have
to contain every pole, which compactness forbids. Thus the space also
[fails to have countable type](../../theorems/countable-type-implies-pointwise-countable-type.md).

The space is [$T_1$](t1.md) and [scattered](scattered.md).
Adjacent poles [cannot be separated](t2.md) by disjoint open sets.
At the first pole the second row [witnesses uncountable tightness](countable-tightness.md).
Replacing the rows by countable grids gives a
[countable space](../linked-grid-rows/index.md) that also fails pointwise
countable type.
