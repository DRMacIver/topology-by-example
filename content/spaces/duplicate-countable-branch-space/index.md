---
name: Alexandroff duplicate of the countable branch space
construction:
  operator: alexandroff-duplicate
  args: [countable-branch-space]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point
  module: TopologyByExample.Spaces.DuplicateBranchSpace
forms:
  subject: the Alexandroff duplicate of the countable branch space
---
## Definition

Let $X$ be the [countable branch space](../countable-branch-space/index.md).
Its [Alexandroff duplicate](../../operators/alexandroff-duplicate.md) has two
copies of $X$. All points of the outer copy are isolated. Since $X$ is
[T₁](../countable-branch-space/t1.md), a basic neighbourhood of an inner
point consists of both copies of an open neighbourhood in $X$, with the
corresponding outer point removed.

## Description

The duplicate is [countable](../../theorems/alexandroff-duplicate-countable.md),
[T₁](../../theorems/alexandroff-duplicate-t1.md) and
[Baire](../../theorems/alexandroff-duplicate-baire.md).
It is [core-compact](../../theorems/alexandroff-duplicate-core-compact.md)
but [fails even weak local compactness](../../theorems/alexandroff-duplicate-weakly-locally-compact.md),
as the same holds in the [original space](../countable-branch-space/index.md).

It is neither [coherent](../../theorems/alexandroff-duplicate-coherent.md)
nor [first countable](../../theorems/alexandroff-duplicate-first-countable.md),
since either property would pass to $X$.
