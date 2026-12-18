---
name: "Collapsed Bernstein set times Bernstein’s connected set"
construction:
  operator: product
  args: [collapsed-bernstein-set, bernstein-connected-set]
conditions:
- {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CollapsedBernstein.Space × TopologyByExample.BernsteinPlane.carrier"
  module: TopologyByExample.Spaces.CollapsedBernsteinProducts
forms:
  subject: "the collapsed Bernstein set times Bernstein’s connected set"
---
## Definition

Take the [product](../../operators/product.md) of the
[collapsed Bernstein set](../collapsed-bernstein-set/index.md) with
[Bernstein’s connected set](../bernstein-connected-set/index.md).

## Description

The product is [perfectly normal](perfectly-normal.md) and has
[countable tightness](countable-tightness.md), yet it is
[not sequential](sequential.md).
