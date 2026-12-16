---
name: Cofinite-point extension of the Alexandroff duplicate of the countable branch space
construction:
  operator: cofinite-point
  args: [duplicate-countable-branch-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.CountableCoreExample.duplicate_extension_nontrivial}
lean:
  type: TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle08
forms:
  subject: the cofinite-point extension of the Alexandroff duplicate of the countable branch space
---
## Definition

Let $Y$ be the [Alexandroff duplicate of the countable branch space](../duplicate-countable-branch-space/index.md).
Form the [cofinite-point extension](../../operators/cofinite-point.md) $E(Y)$.
The space $Y$ is open, and the open neighbourhoods of the new point are
exactly the cofinite sets containing it, since $Y$ is T₁.

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md),
[countable](../../theorems/cofinite-point-countable.md),
[T₁](../../theorems/cofinite-point-t1.md) and
[Baire](../../theorems/cofinite-point-baire.md).
Like $Y$, it is [core-compact](../../theorems/cofinite-point-core-compact.md)
but [not locally compact](../../theorems/cofinite-point-locally-compact.md).
Neither [coherence](../../theorems/cofinite-point-coherent.md)
nor [first countability](../../theorems/cofinite-point-first-countable.md)
can hold, since either property would pass to $Y$.
