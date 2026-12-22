---
name: Cylinder on the closed extension of the rigid tree layer
construction:
  operator: product
  args: [closed-extension-rigid-tree-layer, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedExtension TopologyByExample.RigidTreeLayer.X × unitInterval"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the cylinder on the closed extension of the rigid tree layer
---
## Definition

Form the [product](../../operators/product.md) of the
[closed extension of the rigid tree layer](../closed-extension-rigid-tree-layer/index.md)
with the [unit interval](../unit-interval/index.md).
