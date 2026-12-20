---
name: Product of the extended comb and the open extension of the interval
construction:
  operator: product
  args: [closed-extension-descending-comb, open-extension-unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedExtension TopologyByExample.DescendingComb × TopologyByExample.OpenExtension unitInterval"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the product of the extended comb and the open extension of the interval
---
## Definition

Take the [product](../../operators/product.md) of the
[closed extension of the descending comb](../closed-extension-descending-comb/index.md)
and the [open extension of the interval](../open-extension-unit-interval/index.md).
