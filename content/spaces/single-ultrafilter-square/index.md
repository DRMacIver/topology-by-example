---
name: Square of the single ultrafilter space
construction:
  operator: product
  args: [single-ultrafilter, single-ultrafilter]
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨(none, none)⟩"}
lean:
  type: "TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ) × TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the square of the single ultrafilter space
---
## Definition

The [product](../../operators/product.md) of the [single ultrafilter space](../single-ultrafilter/index.md) with itself.

## Description

Although the [single ultrafilter space](../single-ultrafilter/index.md) is extremally disconnected, its square is [not extremally disconnected](extremally-disconnected.md).
