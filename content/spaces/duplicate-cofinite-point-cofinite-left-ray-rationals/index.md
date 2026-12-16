---
name: Alexandroff duplicate of the cofinite-point extension of the rational left ray space with finite deletions
construction:
  operator: alexandroff-duplicate
  args: [cofinite-point-cofinite-left-ray-rationals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle12
forms:
  subject: the Alexandroff duplicate of the cofinite-point extension of the rational left ray space with finite deletions
---
## Definition

Let $Y$ be the [cofinite-point extension of the rational left ray space with finite deletions](../cofinite-point-cofinite-left-ray-rationals/index.md).
Take the [Alexandroff duplicate](../../operators/alexandroff-duplicate.md) of $Y$.
The outer copy of each point is isolated. At the inner copy of $y$, take
both copies of a neighbourhood of $y$ and delete the outer copy of $y$.
These sets form a neighbourhood base since $Y$ is T₁.

## Description

The duplicate is [compact](../../theorems/alexandroff-duplicate-compact.md)
and [Baire](../../theorems/alexandroff-duplicate-baire.md).
It is [countable](../../theorems/alexandroff-duplicate-countable.md),
[T₁](../../theorems/alexandroff-duplicate-t1.md) and
[first countable](../../theorems/alexandroff-duplicate-first-countable.md),
hence [second countable](../../theorems/countable-first-countable-implies-second-countable.md).
It is [locally compact](../../theorems/alexandroff-duplicate-locally-compact.md)
but [has no basis of compact open sets](../../theorems/alexandroff-duplicate-compact-open-basis.md).
