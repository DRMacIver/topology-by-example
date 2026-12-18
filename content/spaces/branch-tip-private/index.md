---
name: Private extension of the binary tree with a generic tip
construction:
  operator: private-extension
  args: [branch-tip]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.BranchTip.Space
  module: TopologyByExample.Spaces.BranchTipMore
forms:
  subject: the private extension of the binary tree with a generic tip
---
## Definition

Take the [private extension](../../operators/private-extension.md)
of the [binary tree with a generic tip](../branch-tip/index.md).
Adjoin two isolated leaves to each point of the tree, including
the tip. An open set has open trace on the tree and contains both
leaves of each point in its trace.

## Description

The private leaves give a [regular open basis](../../theorems/private-extension-basis.md).
The [failure of first countability](../branch-tip/first-countable.md)
persists in the extension since it contains the tree as a subspace.
The order along each branch ensures [coherence](coherent.md).
