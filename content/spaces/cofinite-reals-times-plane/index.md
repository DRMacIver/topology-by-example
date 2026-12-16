---
name: Product of the cofinite real line with the Euclidean plane
construction:
  operator: product
  args: [cofinite-reals, plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: CofiniteTopology ℝ × ℝ × ℝ
  module: TopologyByExample.Spaces.General.Bundle16
forms:
  subject: the product of the cofinite real line with the Euclidean plane
---
## Definition

Take the [cofinite topology on the real line](../cofinite-reals/index.md)
and form its product with the [Euclidean plane](../plane/index.md).

## Description

The plane coordinate allows points to be joined by embedded arcs,
both [globally](embedded-arc-connected.md) and
[locally](locally-embedded-arc-connected.md).
It also [obstructs coherence](../../theorems/product-coherence-sequences.md).
Indeed, in the cofinite factor any injective sequence converges to
every point, and the plane has a nontrivial convergent sequence.
