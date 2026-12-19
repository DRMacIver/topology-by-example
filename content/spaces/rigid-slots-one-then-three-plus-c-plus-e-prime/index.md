---
name: 'Rigid dendrite sum with one copy of type $0$ and three of each other type $\sqcup$ four-point crown $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-one-then-three-plus-c, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the sum with one slot of the first type and three of each other type plus the four-point crown and the nonseparable rigid CW-complex component'
---
## Definition

Let $X$ be the [sum of rigid dendrites](../rigid-slots-one-then-three/index.md) with one copy of type $0$ and three of each remaining type.
Form the [disjoint sum](../../operators/sum.md) of $X$, the [four-point crown](../four-point-crown/index.md) and the [component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md).

## Description

The homeomorphism group of $X$ [is nonabelian](../../families/rigid-slot-sums/values/abelian-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-abelian-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The crown is [not rigid](../four-point-crown/rigid.md), so [neither is the sum](../../theorems/sum-not-rigid-clauses.md).
The CW complex component is [not separable](../nonseparable-rigid-cw-complex-component/separable.md), so [neither is the sum](../../theorems/sum-separable.md).
