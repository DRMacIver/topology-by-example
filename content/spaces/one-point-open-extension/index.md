---
name: Open extension of the one-point space
construction:
  operator: open-extension
  args: [one-point-space]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.OpenExtension Unit"
  module: TopologyByExample.Operators.SparseTwin001
forms:
  subject: the open extension of the one-point space
---
## Definition

The space is the [open extension](../../operators/open-extension.md) of the [one-point space](../one-point-space/index.md): a two-point space in which one point is open and the added point has only the whole space as a neighbourhood.

## Description

The one-point space is [injectively path connected](../../properties/injectively-path-connected.md) and [locally injectively path connected](../../properties/locally-injectively-path-connected.md), while its open extension is [not injectively path connected](../../theorems/open-extension-not-injectively-path-connected-of-totally-path-disconnected.md) and hence [not locally injectively path connected](../../theorems/open-extension-locally-injectively-path-connected.md).
