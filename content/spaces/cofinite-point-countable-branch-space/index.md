---
name: Cofinite-point extension of the countable branch space
construction:
  operator: cofinite-point
  args: [countable-branch-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.CountableCoreExample.Point
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cofinite-point extension of the countable branch space
---
## Definition

Take the [countable branch space](../countable-branch-space/index.md) and
adjoin a point $p$ by the [cofinite-point extension](../../operators/cofinite-point.md).
The original space is open and [T₁](../countable-branch-space/t1.md), so the
open neighbourhoods of $p$ are precisely the cofinite sets containing $p$.

## Description

The resulting space is [compact](../../theorems/cofinite-point-compact.md),
[countable](../../theorems/cofinite-point-countable.md) and
[T₁](../../theorems/cofinite-point-t1.md).
It is [core-compact](../../theorems/cofinite-point-core-compact.md)
but [not locally compact](../../theorems/cofinite-point-locally-compact.md),
since the same holds for the original space. The original space also rules out
[coherence](../../theorems/cofinite-point-coherent.md)
and [first countability](../../theorems/cofinite-point-first-countable.md).

The extension [is not Baire](../../theorems/cofinite-point-baire.md).
Indeed, if the original space were Baire, it would be
[of second category](../../theorems/baire-nonempty-implies-second-category.md)
and so [have an isolated point](../../theorems/countable-t1-second-category-implies-isolated-point.md).
An open singleton would contradict
[the empty interior of every compact subset](../countable-branch-space/nowhere-locally-compact.md).
