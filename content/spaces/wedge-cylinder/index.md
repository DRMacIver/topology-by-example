---
name: Cylinder on the unit interval wedged with Sierpiński space
construction:
  operator: product
  args: [unit-interval-sierpinski-wedge, unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.ClosedPointWedge unitInterval Prop × unitInterval"
  module: TopologyByExample.Spaces.WedgeCylinder
---
## Definition

Form the [product](../../operators/product.md) of the
[unit interval wedged with Sierpiński space](../unit-interval-sierpinski-wedge/index.md)
with the [unit interval](../unit-interval/index.md). Its two parts are a
closed square and an extra copy of the interval above the point of attachment.
