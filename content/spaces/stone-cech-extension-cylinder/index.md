---
name: Cylinder on the closed extension of the Stone–Čech compactification of the natural numbers
construction:
  operator: product
  args: [closed-extension-stone-cech-naturals, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedExtension (Ultrafilter ℕ) × unitInterval"
  module: TopologyByExample.Theorems.OpenExtensionProductGroup
forms:
  subject: the cylinder on the closed extension of the Stone–Čech compactification of the natural numbers
---
## Definition

Form the [product](../../operators/product.md) of the
[closed extension of the Stone–Čech compactification of the natural numbers](../closed-extension-stone-cech-naturals/index.md)
with the [unit interval](../unit-interval/index.md).
