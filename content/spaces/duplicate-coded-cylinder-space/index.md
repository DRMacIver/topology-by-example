---
name: Alexandroff duplicate of the coded cylinder space
construction:
  operator: alexandroff-duplicate
  args: [coded-cylinder-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point
  module: TopologyByExample.Spaces.CodedCylinderSpace
forms:
  subject: the Alexandroff duplicate of the coded cylinder space
---
## Definition

Take the [Alexandroff duplicate](../../operators/alexandroff-duplicate.md)
of the [coded cylinder space](../coded-cylinder-space/index.md).
Each finite word has an inner and an outer copy. The outer copies are
isolated. At the inner copy of a word $s$, take both copies of a basic
neighbourhood of $s$ and delete the outer copy of $s$. These sets form
a local base since the original space is [T₁](../coded-cylinder-space/t1.md).

## Description

The duplicate is [Baire](../../theorems/alexandroff-duplicate-baire.md),
[countable](../../theorems/alexandroff-duplicate-countable.md),
[T₁](../../theorems/alexandroff-duplicate-t1.md) and
[first countable](../../theorems/alexandroff-duplicate-first-countable.md),
hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md).

It is [core-compact](../../theorems/alexandroff-duplicate-core-compact.md).
The failures of [weak local compactness](../../theorems/alexandroff-duplicate-weakly-locally-compact.md)
and [coherence](../../theorems/alexandroff-duplicate-coherent.md) in the
original space persist in the duplicate.
