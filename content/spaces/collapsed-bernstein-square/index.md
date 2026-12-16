---
name: "Square of the collapsed Bernstein set"
construction:
  operator: product
  args: [collapsed-bernstein-set, collapsed-bernstein-set]
conditions:
- {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CollapsedBernstein.Space × TopologyByExample.CollapsedBernstein.Space"
  module: TopologyByExample.Spaces.CollapsedBernsteinProducts
forms:
  subject: "the square of the collapsed Bernstein set"
---
## Definition

Take the [product](../../operators/product.md) of the
[collapsed Bernstein set](../collapsed-bernstein-set/index.md) with
itself.

## Description

The product is [perfectly normal](perfectly-normal.md) and has
[countable tightness](countable-tightness.md), yet it is
[not sequential](sequential.md).
