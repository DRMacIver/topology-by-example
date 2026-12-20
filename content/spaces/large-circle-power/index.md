---
name: Circle power indexed by the subsets of the real line
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LargeCirclePower.nontrivial}
lean:
  type: TopologyByExample.LargeCirclePower.Space
  module: TopologyByExample.Spaces.LargeCirclePower
forms:
  subject: the circle power indexed by the subsets of the real line
---
## Definition

Take the product of one copy of the [circle](../circle/index.md)
for every subset of $\mathbb R$.

## Description

This [compact](compact.md), [connected](connected.md)
[topological group](admits-topological-group-structure.md) is
[strongly locally homogeneous](strongly-locally-homogeneous.md).
Its [cardinality](cardinality-at-most-2-to-c.md) exceeds
$2^{\mathfrak c}$, the [upper bound for separable Hausdorff spaces](../../theorems/separable-t2-implies-cardinality-at-most-2-to-c.md).
