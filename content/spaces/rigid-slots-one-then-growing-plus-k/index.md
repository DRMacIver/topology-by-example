---
name: 'Sum of the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$ and the rigid continuum cube'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-one-then-growing, rigid-continuum-cube]
forms:
  subject: 'the sum of the sum with one slot of the first type and $n+2$ of the $n$-th type for $n \ge 1$ and the rigid continuum cube'
---
## Definition

Let $X$ be the [sum of rigid dendrites](../rigid-slots-one-then-growing/index.md) with one copy of type $0$ and $n+2$ copies of type $n$ for $n \ge 1$.
Form the [disjoint sum](../../operators/sum.md) of $X$ and the [rigid continuum cube](../rigid-continuum-cube/index.md).

## Description

The homeomorphism group of $X$ [contains an element of infinite order](../../families/rigid-slot-sums/values/torsion-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-torsion-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The rigid continuum cube is [not sequentially compact](../rigid-continuum-cube/sequentially-compact.md), so [neither is the sum](../../theorems/sum-sequentially-compact.md).
