---
name: Private extension of the parity tree
construction:
  operator: private-extension
  args: [parity-tree]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.ParityTree.Space
  module: TopologyByExample.Spaces.ParityTreePoints
forms:
  subject: the private extension of the parity tree
---
## Definition

Take the [private extension](../../operators/private-extension.md)
of the [parity tree](../parity-tree/index.md). Each point receives
two isolated leaves that belong to every neighbourhood of the point.

## Description

The leaves give a [regular open basis](../../theorems/private-extension-basis.md).
The extension remains [coherent](coherent.md) and retains
[local compactness](../../theorems/private-extension-locally-compact.md)
and [local connectedness](../../theorems/private-extension-locally-connected.md).
Yet it [fails local path connectedness](../../theorems/private-extension-locally-path-connected.md),
since a path between original points would project to one in the tree
and the [path obstruction](../parity-tree/locally-path-connected.md)
persists in the expanded neighbourhood of the root limit.
