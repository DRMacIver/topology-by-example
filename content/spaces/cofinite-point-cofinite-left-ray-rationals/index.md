---
name: Cofinite-point extension of the rational left ray space with finite deletions
construction:
  operator: cofinite-point
  args: [cofinite-left-ray-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
forms:
  subject: the cofinite-point extension of the rational left ray space with finite deletions
---
## Definition

Take the [cofinite-point extension](../../operators/cofinite-point.md) of the
[rationals with the join of the cofinite and left ray topologies](../cofinite-left-ray-rationals/index.md).
The rationals form an open subspace. The new point has the cofinite sets
containing it as its open neighbourhoods, since the original space is
[T₁](../cofinite-left-ray-rationals/t1.md).

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md)
but [fails to be Baire](../../theorems/cofinite-point-baire.md), as does the original space.
It is [countable](../../theorems/cofinite-point-countable.md),
[T₁](../../theorems/cofinite-point-t1.md) and
[first countable](../../theorems/cofinite-point-first-countable.md),
hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md).
It is [locally compact](../../theorems/cofinite-point-locally-compact.md)
but [has no basis of compact open sets](../../theorems/cofinite-point-compact-open-basis.md).
