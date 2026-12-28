---
name: Katětov extension of the discrete rows with a final row
construction:
  operator: katetov-extension
  args: [limit-rows]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.LimitRows.extension_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.LimitRows.extension_nontrivial}
lean:
  type: TopologyByExample.KatetovExtension TopologyByExample.LimitRows.Space
  module: TopologyByExample.Spaces.KatetovLimitRows
forms:
  subject: the Katětov extension of the discrete rows with a final row
---
## Definition

Take the [Katětov extension](../../operators/katetov-extension.md)
of the [discrete rows with a final row](../limit-rows/index.md).
Write $p$ for the original point outside the rows.

## Description

The original space is [Hausdorff](../limit-rows/t2.md), so the
extension is [H-closed](../../theorems/katetov-extension-h-closed.md).
It has a [small diagonal](small-diagonal.md). Nevertheless the original
point $p$ [is not a $G_\delta$ point](../limit-rows/gdelta-points.md)
even in the original subspace, so the extension
[fails to have $G_\delta$ points](../../theorems/katetov-extension-gdelta-points.md).
It also [inherits](../../theorems/katetov-extension-cozero-complemented.md)
the [failure of cozero complementation](../limit-rows/cozero-complemented.md).
