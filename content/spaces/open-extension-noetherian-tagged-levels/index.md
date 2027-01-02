---
name: Open extension of the Noetherian tagged level space
construction:
  operator: open-extension
  args: [noetherian-tagged-levels]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.TaggedLevels.Blocks.Point
  module: TopologyByExample.Spaces.TransversalNoetherian.Profile
forms:
  subject: the open extension of the Noetherian tagged level space
---
## Definition

Take the [open extension](../../operators/open-extension.md) of
the [Noetherian tagged level space](../noetherian-tagged-levels/index.md)
$X$. Its underlying set is $X\cup\{p\}$ for a new point $p$.
Its open sets are the open subsets of $X$ and the entire extension.

## Description

The new point is a [focal point](../../theorems/open-extension-has-focal-point.md).
The extension remains [Noetherian](../../theorems/open-extension-noetherian.md),
[hyperconnected](../../theorems/open-extension-hyperconnected.md)
and [strongly Fréchet–Urysohn](../../theorems/open-extension-strongly-frechet-urysohn.md).
It retains the [partial transversal dichotomy](../../theorems/open-extension-partial-transversal-dichotomy.md)
and still [fails the full one](../../theorems/open-extension-full-transversal-dichotomy.md).
