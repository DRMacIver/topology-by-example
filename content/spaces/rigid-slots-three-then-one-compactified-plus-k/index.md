---
name: 'One-point compactification of a rigid dendrite sum with three copies of type $0$ and one of each other type $\sqcup$ rigid continuum cube'
aliases: []
construction:
  operator: sum
  args: [rigid-slots-three-then-one-compactified, rigid-continuum-cube]
forms:
  subject: 'the sum of the compactified sum with three slots of the first type and one of each other type and the rigid continuum cube'
---
## Definition

Let $X$ be the [one-point compactification](../rigid-slots-three-then-one-compactified/index.md) of the rigid dendrite sum with three copies of type $0$ and one of each remaining type.
Form the [disjoint sum](../../operators/sum.md) of $X$ and the [rigid continuum cube](../rigid-continuum-cube/index.md). The point at infinity belongs to the clopen summand $X$.

## Description

The homeomorphism group of $X$ [is nonabelian](../../families/rigid-slot-compactifications/values/abelian-homeomorphism-group-false.md). [Extending by the identity](../../theorems/sum-abelian-homeo-reflects.md) on the complement of $X$ gives the same conclusion for the whole sum.
The rigid continuum cube is [not sequentially compact](../rigid-continuum-cube/sequentially-compact.md), so [neither is the sum](../../theorems/sum-sequentially-compact.md).
