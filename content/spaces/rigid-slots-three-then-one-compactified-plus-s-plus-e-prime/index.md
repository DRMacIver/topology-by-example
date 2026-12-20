---
name: 'One-point compactification of a rigid dendrite sum with three copies of type $0$ and one of each other type $\sqcup$ Sierpiński space $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-three-then-one-compactified-plus-s, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the compactified sum with three slots of the first type and one of each other type plus the Sierpiński space and the nonseparable rigid CW-complex component'
---
## Definition

Let $X$ be the [one-point compactification](../rigid-slots-three-then-one-compactified/index.md) of the rigid dendrite sum with three copies of type $0$ and one of each remaining type.
Form the [disjoint sum](../../operators/sum.md) of $X$, the [Sierpiński space](../sierpinski-space/index.md) and the [component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md). The point at infinity belongs to the clopen summand $X$.

## Description

The homeomorphism group of $X$ [is nonabelian](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-abelian-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The Sierpiński space is [not T₁](../sierpinski-space/t1.md), so [neither is the sum](../../theorems/sum-t1.md).
The CW complex component is [not separable](../nonseparable-rigid-cw-complex-component/separable.md), so [neither is the sum](../../theorems/sum-separable.md).
