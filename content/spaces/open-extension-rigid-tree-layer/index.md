---
name: Open extension of the rigid tree layer
aliases: []
cross_ids: {}
construction:
  operator: open-extension
  args: [rigid-tree-layer]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.RigidTreeLayer.X
  module: TopologyByExample.Spaces.GroupsAndActions.Bundle08
forms:
  subject: the open extension of the rigid tree layer
---
## Definition

The space is the [open extension](../../operators/open-extension.md) of the [rigid tree layer](../rigid-tree-layer/index.md).

## Description

The rigid tree layer is countable, totally disconnected and rigid, so its open extension has a [dispersion point](../../theorems/open-extension-dispersion-point.md) and is [rigid](../../theorems/open-extension-rigid.md).
