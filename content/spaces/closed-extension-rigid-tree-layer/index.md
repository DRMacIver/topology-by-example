---
name: Closed extension of the rigid tree layer
aliases: []
cross_ids: {}
construction:
  operator: closed-extension
  args: [rigid-tree-layer]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the closed extension of the rigid tree layer
---
## Definition

The space is the [closed extension](../../operators/closed-extension.md) of the [rigid tree layer](../rigid-tree-layer/index.md).

## Description

The rigid tree layer is [totally separated](../rigid-tree-layer/totally-separated.md), hence totally disconnected, and [rigid](../rigid-tree-layer/rigid.md), so its closed extension has a [dispersion point](../../theorems/closed-extension-dispersion-point.md) and is [rigid](../../theorems/closed-extension-rigid.md).
