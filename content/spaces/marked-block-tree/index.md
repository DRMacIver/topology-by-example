---
name: Marked power-set block tree
construction:
  operator: wedge
  args: [large-block-tree-power, sierpinski-space]
lean:
  type: TopologyByExample.ClosedPointWedge (TopologyByExample.LargeBlockTrees.Tree TopologyByExample.LargeBlockTrees.Power) Prop
  module: TopologyByExample.Operators.ConsolidatedPart03
forms:
  subject: the marked power-set block tree
---
## Definition

Take the [closed-point wedge](../../operators/wedge.md) of the
[power-set block tree](../large-block-tree-power/index.md) and
[Sierpiński space](../sierpinski-space/index.md). This adds one
isolated point to the tree. A subset is open if its trace on the
tree is open and, whenever it contains the point of attachment,
it also contains the added point.

## Description

The tree is [uniquely homogeneous](../large-block-tree-power/uniquely-homogeneous.md)
and its [countable subsets are closed](../large-block-tree-power/countable-sets-closed.md).
Attaching [rigid](../sierpinski-space/rigid.md) Sierpiński space makes
the wedge [rigid](../../theorems/wedge-uniquely-homogeneous-rigid.md).
The [closed discrete set](../large-block-tree-power/closed-discrete-continuum.md)
of inverses of the generators remains
[closed and discrete in the wedge](../../theorems/wedge-closed-discrete-continuum.md).
