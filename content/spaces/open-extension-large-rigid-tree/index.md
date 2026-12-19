---
name: Open extension of a rigid ultrafilter tree
construction:
  operator: open-extension
  args: [large-rigid-tree-2-to-c]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension (TopologyByExample.LargeRigidTree.Space (ℝ × Set ℝ))
  module: TopologyByExample.Operators.SparseTwin001
forms:
  subject: the open extension of the rigid ultrafilter tree
---
## Definition

Take the [rigid ultrafilter tree](../large-rigid-tree-2-to-c/index.md)
of cardinality $2^{\mathfrak c}$ and adjoin a point whose only open
neighbourhood is the whole space. Retain every open set of the tree.
This is the [open extension](../../operators/open-extension.md) of the tree.

## Description

The tree [fails the countable chain condition](../large-rigid-tree-2-to-c/countable-chain-condition.md)
and so is [nonseparable](../../theorems/separable-implies-countable-chain-condition.md).
Its [open extension is nonseparable](../../theorems/open-extension-separable.md)
as well. With no countable dense sets to compare, it is
[countable dense homogeneous](../../theorems/not-separable-implies-countable-dense-homogeneous.md).
It remains [rigid](../../theorems/open-extension-rigid.md).

The tree is [submetrizable](../large-rigid-tree-2-to-c/submetrizable.md),
so it is Hausdorff and hence [sober](../../theorems/t2-implies-sober.md).
The extension is [sober](../../theorems/open-extension-sober.md) and
[connected](../../theorems/open-extension-connected.md), and it
[fails $R_0$](../../theorems/open-extension-not-r0.md).
