---
name: Katětov extension of the labelled Golomb sheets
construction:
  operator: katetov-extension
  args: [labelled-golomb-sheets]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.JoinedGolomb.extension_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.JoinedGolomb.extension_nontrivial}
lean:
  type: TopologyByExample.KatetovExtension TopologyByExample.JoinedGolomb.Example
  module: TopologyByExample.Spaces.KatetovLabels
forms:
  subject: the Katětov extension of the labelled Golomb sheets
---
## Definition

Take the [Katětov extension](../../operators/katetov-extension.md)
of the [labelled Golomb sheets](../labelled-golomb-sheets/index.md).
Write $X$ for the space of sheets and $Y$ for its space of labels.

## Description

Since $X$ has
[countable closed pseudocharacter](../labelled-golomb-sheets/countable-closed-pseudocharacter.md),
it is [Hausdorff](../../theorems/countable-closed-pseudocharacter-implies-t2.md).
Thus the extension is [H-closed](../../theorems/katetov-extension-h-closed.md).
It [inherits](../../theorems/katetov-extension-superconnected.md)
[superconnectedness](../labelled-golomb-sheets/superconnected.md) from $X$.

The [layer over one](../labelled-golomb-sheets/results/layer.md)
remains [closed in the extension](countably-metacompact.md).
Its summands obstruct [countable metacompactness](countably-metacompact.md)
and the [D-space property](van-douwen-d-space.md).
The [nonabelian fundamental group](../labelled-golomb-sheets/abelian-fundamental-group.md)
also [persists](../../theorems/katetov-extension-homotopy.md).
