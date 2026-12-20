---
name: Cofinite row extension of the Sorgenfrey line
construction:
  operator: cofinite-row
  args: [sorgenfrey-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.CofiniteRow TopologyByExample.SorgenfreyLine
  module: TopologyByExample.Theorems.CofiniteRowCovers
forms:
  subject: the cofinite row extension of the Sorgenfrey line
---
## Definition

Take the [cofinite row extension](../../operators/cofinite-row.md)
of the [Sorgenfrey line](../sorgenfrey-line/index.md). The added
points are isolated and form a sequence converging to every original
point.

## Description

The Sorgenfrey line is [separable](../sorgenfrey-line/separable.md)
and [paracompact](../../theorems/regular-lindelof-implies-paracompact.md),
hence [metacompact](../../theorems/paracompact-implies-metacompact.md).
The extension is [separable](../../theorems/cofinite-row-separable.md)
and [metacompact](../../theorems/cofinite-row-metacompact.md) too,
so it is [Lindelöf](../../theorems/separable-metacompact-implies-lindelof.md)
and has [countable extent](../../theorems/lindelof-implies-countable-extent.md).

The common convergent sequence makes the extension
[pseudocompact](../../theorems/cofinite-row-pseudocompact.md).
It cannot be [$\omega$-Lindelöf](../../theorems/cofinite-row-omega-lindelof-reflection.md)
since the [Sorgenfrey line fails this property](../sorgenfrey-line/omega-lindelof.md).
