---
name: 'Rigid dendrite sum with three copies of type $0$ and one of each other type $\sqcup$ rigid continuum cube $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-three-then-one-plus-k, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum with three slots of the first type and one of each other type plus the rigid continuum cube and the nonseparable rigid CW-complex component'
---
## Definition

Let $X$ be the [sum of rigid dendrites](../rigid-slots-three-then-one/index.md) with three copies of type $0$ and one of each remaining type.
Form the [disjoint sum](../../operators/sum.md) of $X$, the [rigid continuum cube](../rigid-continuum-cube/index.md) and the [component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

## Description

The homeomorphism group of $X$ [is nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-abelian-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The rigid continuum cube is [not sequentially compact](../rigid-continuum-cube/sequentially-compact.md), so [neither is the sum](../../theorems/sum-sequentially-compact.md).
The CW complex component is [not separable](../nonseparable-rigid-cw-complex-component/separable.md), so [neither is the sum](../../theorems/sum-separable.md).
