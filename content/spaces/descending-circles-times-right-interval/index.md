---
name: Descending circles times the right order unit interval
construction:
  operator: product
  args: [descending-circles, right-order-unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DescendingCircles.Point × Topology.WithUpper (Set.Icc (0 : ℝ) 1)"
  module: TopologyByExample.Spaces.DescendingCirclesProduct
forms:
  subject: the product of the descending circles and the right order unit interval
---
## Definition

Let $D$ be the [space of descending circles](../descending-circles/index.md)
with limit point $p$, and let $J$ be the
[unit interval with the right order topology](../right-order-unit-interval/index.md).
Give $D\times J$ the [product topology](../../operators/product.md).

## Description

The space $D$ is [$LC$](../descending-circles/lc.md), hence
[locally path connected](../../theorems/lc-implies-locally-path-connected.md).
The interval $J$ is
[locally injectively path connected](../right-order-unit-interval/locally-injectively-path-connected.md)
and has [no isolated points](../right-order-unit-interval/has-isolated-point.md).
Consequently the product is
[locally injectively path connected](../../theorems/product-locally-path-connected-injectively-path-connected.md).
Yet $(p,0)$ has
[no simply connected neighbourhood](weakly-locally-simply-connected.md).
