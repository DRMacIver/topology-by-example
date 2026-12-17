---
name: Cofinite-point extension of the coded cylinder space
construction:
  operator: cofinite-point
  args: [coded-cylinder-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point
  module: TopologyByExample.Spaces.CodedCylinderSpace
forms:
  subject: the cofinite-point extension of the coded cylinder space
---
## Definition

Form the [cofinite-point extension](../../operators/cofinite-point.md)
of the [coded cylinder space](../coded-cylinder-space/index.md).
The finite words form an open subspace. The open neighbourhoods of the
new point are precisely the cofinite sets containing it, since the original
space is [T₁](../coded-cylinder-space/t1.md).

## Description

This space is [compact](../../theorems/cofinite-point-compact.md),
[countable](../../theorems/cofinite-point-countable.md) and
[T₁](../../theorems/cofinite-point-t1.md).
It is [first countable](../../theorems/cofinite-point-first-countable.md)
and hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md).

It retains [core-compactness](../../theorems/cofinite-point-core-compact.md)
and the failures of [local compactness](../../theorems/cofinite-point-locally-compact.md),
[coherence](../../theorems/cofinite-point-coherent.md)
and the [Baire property](../../theorems/cofinite-point-baire.md)
from the original space.
