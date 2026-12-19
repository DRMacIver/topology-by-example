---
name: 'One-point compactification of a rigid dendrite sum with two copies of each type $\sqcup$ rigid continuum cube $\sqcup$ root component of the nonseparable rigid CW complex'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-two-each-compactified-plus-k, nonseparable-rigid-cw-complex-component]
forms:
  subject: 'the sum of the compactified sum with two slots of each type plus the rigid continuum cube and the nonseparable rigid CW-complex component'
---
## Definition

Let $X$ be the [one-point compactification](../rigid-slots-two-each-compactified/index.md) of the rigid dendrite sum with two copies of each type.
Form the [disjoint sum](../../operators/sum.md) of $X$, the [rigid continuum cube](../rigid-continuum-cube/index.md) and the [component of the nonseparable rigid CW complex](../nonseparable-rigid-cw-complex-component/index.md). The point at infinity belongs to the clopen summand $X$.

## Description

The homeomorphism group of $X$ [is uncountable](../../families/rigid-slot-compactifications/values/countable-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-countable-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The rigid continuum cube is [not sequentially compact](../rigid-continuum-cube/sequentially-compact.md), so [neither is the sum](../../theorems/sum-sequentially-compact.md).
The CW complex component is [not separable](../nonseparable-rigid-cw-complex-component/separable.md), so [neither is the sum](../../theorems/sum-separable.md).
