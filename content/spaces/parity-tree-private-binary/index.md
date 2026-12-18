---
name: Product of the private parity tree extension and the binary prefix tree
construction:
  operator: product
  args: [parity-tree-private, binary-prefix]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PrivateExtension TopologyByExample.ParityTree.Space × TopologyByExample.BinaryPrefix
  module: TopologyByExample.Spaces.ParityTreePoints
forms:
  subject: the product of the private parity tree extension and the binary prefix tree
---
## Definition

Take the [product](../../operators/product.md) of the
[private extension of the parity tree](../parity-tree-private/index.md)
and the [binary prefix tree](../binary-prefix/index.md).
