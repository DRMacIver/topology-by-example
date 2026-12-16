---
name: Closed upper half-plane
aliases: ['$\mathbb{R} \times [0, \infty)$', closed half-plane]
cross_ids:
  pi-base: S000225
construction:
  operator: product
  args: [real-line, half-open-interval]
lean:
  type: "ℝ × Set.Ico (0 : ℝ) 1"
  module: TopologyByExample.Spaces.RealAndMetric.Bundle03
forms:
  subject: the closed upper half-plane
---
## Definition

The space is the product $\mathbb{R} \times [0, 1)$ of the
[real line](../real-line/index.md) and the
[interval $[0, 1)$](../half-open-interval/index.md).

Equivalently, it is the **closed upper half-plane**
$H = \{(x, y) \in \mathbb{R}^2 : y \ge 0\}$ with the topology it inherits from
the [Euclidean plane](../plane/index.md):
[the product is homeomorphic to $H$, a closed subset of the plane](results/homeomorphic-to-half-plane.md).

## Description

The half-plane is the local model of a surface with boundary. In $H$, a point
$(x, 0)$ of the boundary line has the half-discs
$\{(u, v) : (u - x)^2 + v^2 < r^2, \ v \ge 0\}$, $r > 0$, as a base of
neighbourhoods: they are the traces on $H$ of the open discs about $(x, 0)$, and
the topology of the [plane](../plane/index.md) is that of the Euclidean metric.

The factors of $\mathbb{R} \times [0, 1)$ are completely metrizable, σ-compact,
weakly locally compact, path connected and locally path connected, and each of
these passes to the product, since
[a product of two nonempty spaces is completely metrizable iff both factors are](../../theorems/product-completely-metrizable.md),
and likewise for
[σ-compactness](../../theorems/product-sigma-compact.md),
[weak local compactness](../../theorems/product-weakly-locally-compact.md),
[path connectedness](../../theorems/product-path-connected.md) and
[local path connectedness](../../theorems/product-locally-path-connected.md).
It is not compact, since the line is not and
[a product of two nonempty spaces is compact iff both factors are](../../theorems/product-compact.md).
