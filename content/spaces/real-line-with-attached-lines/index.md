---
name: Real line with a line attached at every point
construction:
  operator: attached-lines
  args: [real-line]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AttachedLines ℝ
  module: TopologyByExample.Theorems.AttachedLineSymmetric
forms:
  subject: the real line with a line attached at every point
---
## Definition

Attach [a copy of the real line](../../operators/attached-lines.md)
at each point of the [real line](../real-line/index.md), identifying
the origin of the copy with its point of attachment.

## Description

This space is [symmetrizable](../../theorems/attached-lines-symmetrizable.md)
and [contractible](../../theorems/attached-lines-contractible.md),
so the entire space provides a simply connected neighbourhood of each
point. At any point of the original line, the other punctured lines
[witness failure of the Fréchet–Urysohn property](../../theorems/attached-lines-frechet.md).
In particular the space fails to be a [$W$-space](../../theorems/attached-lines-w-space.md).
