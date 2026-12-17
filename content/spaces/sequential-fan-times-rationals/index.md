---
name: Sequential fan times the rationals
construction:
  operator: product
  args: [sequential-fan, rationals]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SequentialFan × ℚ"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the product of the sequential fan and the rationals
---
## Definition

The [product](../../operators/product.md) of the [sequential fan](../sequential-fan/index.md) and the [rational numbers](../rationals/index.md).

## Description

Both factors are Fréchet–Urysohn and hence sequential, yet the product is [not sequential](sequential.md) and therefore not Fréchet–Urysohn.
