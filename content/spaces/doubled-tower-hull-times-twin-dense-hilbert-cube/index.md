---
name: "Space of two convex hulls of the Franklin–Rajagopalan space glued along the indices, times the Hilbert cube with two dense sets declared open"
construction:
  operator: product
  args: [doubled-tower-hull, twin-dense-hilbert-cube]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.DoubledTowerHull × TopologyByExample.TwinCube.Space"
  module: TopologyByExample.Spaces.TwinCube
forms:
  subject: "the product of the space of two convex hulls of the Franklin–Rajagopalan space glued along the indices and the Hilbert cube with two dense sets declared open"
---
## Definition

Let $X$ be the [space of two convex hulls of the Franklin–Rajagopalan space glued along the indices](../doubled-tower-hull/index.md), and let $Y$ be the [Hilbert cube with two dense sets declared open](../twin-dense-hilbert-cube/index.md). The space is the [product](../../operators/product.md) $X\times Y$.

## Description

The space $X$ is [semiregular](../doubled-tower-hull/semiregular.md) but [not Urysohn](../doubled-tower-hull/urysohn.md): each of the two hulls has its own copy of the origin, and these two points do not have disjoint closed neighbourhoods. Since $Y$ is [semiregular](../twin-dense-hilbert-cube/semiregular.md), the product is [semiregular](../../theorems/product-semiregular.md) but [not Urysohn](../../theorems/product-urysohn.md).

The space $Y$ is [pseudocompact](../twin-dense-hilbert-cube/pseudocompact.md), and $X$ is [sequentially compact](../doubled-tower-hull/sequentially-compact.md). So the product is [pseudocompact](../../theorems/product-pseudocompact-sequentially-compact-factor.md). It is at the same time [a countable union of nowhere dense sets](../../theorems/product-second-category-factors.md), because [$Y$ is](../twin-dense-hilbert-cube/second-category.md).

The space $X$ is [separable](../doubled-tower-hull/separable.md), and $Y$ even has [a countable base](../twin-dense-hilbert-cube/second-countable.md), so the product is [separable](../../theorems/product-separable.md). It [does not have countable tightness](../../theorems/product-countable-tightness-factors.md), because $X$ [does not](../doubled-tower-hull/countable-tightness.md).

The space $X$ is [path connected](../doubled-tower-hull/path-connected.md) and [locally path connected](../doubled-tower-hull/locally-path-connected.md). The space $Y$ is [injectively path connected](../twin-dense-hilbert-cube/injectively-path-connected.md), hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md), and [locally injectively path connected](../twin-dense-hilbert-cube/locally-injectively-path-connected.md), hence [locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md). So the product is [path connected](../../theorems/product-path-connected.md) and [locally path connected](../../theorems/product-locally-path-connected.md).
