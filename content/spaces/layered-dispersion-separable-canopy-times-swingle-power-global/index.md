---
name: "Layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound times the global Swingle expansion with a power fibre"
construction:
  operator: product
  args: [layered-dispersion-separable-canopy, swingle-power-global]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.Layered (TopologyByExample.LayerBases.Fan.layer TopologyByExample.LayerBases.CantorAbsolute false (TopologyByExample.Hanging TopologyByExample.Canopy Unit)) × TopologyByExample.SwinglePowerGlobal"
  module: TopologyByExample.Spaces.SwingleProfiles
forms:
  subject: "the product of the layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound and the global Swingle expansion with a power fibre"
---
## Definition

Let $X$ be the [layered topology over a dense graph with a dispersion point over the absolute of the Cantor set, with the order given by infinitely many minimal elements with a common and a private upper bound](../layered-dispersion-separable-canopy/index.md), and let $Y$ be the [global Swingle expansion with a power fibre](../swingle-power-global/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ has a [dispersion point](../../families/layered-topologies/values/has-dispersion-point.md), but [$Y$ has none](../swingle-power-global/has-dispersion-point.md), and so [the product has none](../../theorems/product-has-dispersion-point-factors.md). The product is [not countably metacompact](../../theorems/product-countably-metacompact-first-factor.md), since [$X$ is not](../../families/layered-topologies/values/countably-metacompact.md), and it is [not regular](../../theorems/product-regular.md), since [$X$ is not](../../families/layered-topologies/values/regular.md). It is [not countably tight](../../theorems/product-countable-tightness-factors.md), since [$X$ is not](../../families/layered-topologies/values/countable-tightness.md).
