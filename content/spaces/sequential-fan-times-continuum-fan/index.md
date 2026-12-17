---
name: Sequential fan times continuum sequential fan
construction:
  operator: product
  args: [sequential-fan, continuum-sequential-fan]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.SequentialFan × TopologyByExample.CoreProductTransfers.ContinuumSequentialFan"
  module: TopologyByExample.Operators.CoreProductTransfers
forms:
  subject: the product of the sequential fan and the continuum sequential fan
---
## Definition

The [product](../../operators/product.md) of the [sequential fan](../sequential-fan/index.md) and the [continuum sequential fan](../continuum-sequential-fan/index.md).

## Description

Both factors are Fréchet–Urysohn and hence countably tight, yet their product does [not have countable tightness](countable-tightness.md).
