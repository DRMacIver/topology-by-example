---
name: Tree of planes with paired attachments
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PairedPlane.Stars.Example
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle14
forms:
  subject: the tree of planes with paired attachments
---
## Definition

Take the [plane with blocks attached to pairs of rational points](../paired-plane/index.md)
and choose as centre the point numbered zero in the block $K_{(0,0)}$.
Form the [tree of stars](../../theorems/rigid-stars-without-cut-points.md)
with this space on each star.

## Description

The tree is [uniquely homogeneous](uniquely-homogeneous.md) but
[fails cozero complementation](cozero-complemented.md).
