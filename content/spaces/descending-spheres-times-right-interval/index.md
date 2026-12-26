---
name: Descending two-spheres times the right order unit interval
construction:
  operator: product
  args: [descending-spheres, right-order-unit-interval]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DescendingSpheres.Point × Topology.WithUpper (Set.Icc (0 : ℝ) 1)"
  module: TopologyByExample.Spaces.DescendingSpheresProperties
forms:
  subject: the product of the descending two-spheres and the right order unit interval
---
## Definition

Let $X$ be the [space of descending two-spheres](../descending-spheres/index.md)
with limit point $p$. Give the unit interval $J$ its
[right order topology](../right-order-unit-interval/index.md).
Take $X\times J$ with the [product topology](../../operators/product.md).

## Description

The point $(p,0)$ has
[no contractible neighbourhood](weakly-locally-contractible.md).
The second coordinate nevertheless supplies injective paths in
arbitrarily small open neighbourhoods. Indeed, $X$ is
[locally simply connected](../descending-spheres/locally-simply-connected.md),
hence [$LC^1$](../../theorems/locally-simply-connected-implies-lc-one.md) and
[locally path connected](../../theorems/lc-one-implies-locally-path-connected.md).
Since $J$ is
[locally injectively path connected](../right-order-unit-interval/locally-injectively-path-connected.md)
and has [no isolated points](../right-order-unit-interval/has-isolated-point.md),
the [product is locally injectively path connected](../../theorems/product-locally-path-connected-injectively-path-connected.md).
