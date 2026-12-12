---
name: Alexandroff duplicate of the cofinite-point extension of the coded cylinder space
construction:
  operator: alexandroff-duplicate
  args: [cofinite-point-coded-cylinder-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CodedCylinderSpace.Point)
  module: TopologyByExample.Spaces.CodedCylinderSpace
forms:
  subject: the Alexandroff duplicate of the cofinite-point extension of the coded cylinder space
---
## Definition

Let $Y$ be the [cofinite-point extension of the coded cylinder space](../cofinite-point-coded-cylinder-space/index.md).
Form its [Alexandroff duplicate](../../operators/alexandroff-duplicate.md).
Each point of $Y$, including the extra point, has an inner copy and an
isolated outer copy. Since $Y$ is T₁, a basic neighbourhood of an inner
point consists of both copies of a neighbourhood in $Y$ with the corresponding
outer point deleted.

## Description

The duplicate is [compact](../../theorems/alexandroff-duplicate-compact.md),
[Baire](../../theorems/alexandroff-duplicate-baire.md),
[countable](../../theorems/alexandroff-duplicate-countable.md) and
[T₁](../../theorems/alexandroff-duplicate-t1.md).
It is [first countable](../../theorems/alexandroff-duplicate-first-countable.md)
and therefore [second countable](../../theorems/countable-first-countable-implies-second-countable.md).

It is [core-compact](../../theorems/alexandroff-duplicate-core-compact.md),
yet it fails [local compactness](../../theorems/alexandroff-duplicate-locally-compact.md)
and [coherence](../../theorems/alexandroff-duplicate-coherent.md),
since either property would pass to $Y$.
