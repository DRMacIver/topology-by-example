---
name: 'Rigid dendrite sum with three copies of type $0$ and one of each other type $\sqcup$ rigid continuum cube'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-three-then-one, rigid-continuum-cube]
forms:
  subject: 'the sum of the sum with three slots of the first type and one of each other type and the rigid continuum cube'
---
## Definition

Let $X$ be the [sum of rigid dendrites](../rigid-slots-three-then-one/index.md) with three copies of type $0$ and one of each remaining type.
Form the [disjoint sum](../../operators/sum.md) of $X$ and the [rigid continuum cube](../rigid-continuum-cube/index.md).

## Description

The homeomorphism group of $X$ [is nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-abelian-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The rigid continuum cube is [not sequentially compact](../rigid-continuum-cube/sequentially-compact.md), so [neither is the sum](../../theorems/sum-sequentially-compact.md).
