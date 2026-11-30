---
name: Euclidean plane
aliases: ['$\mathbb{R}^2$', plane]
cross_ids:
  pi-base: S000176
construction:
  operator: product
  args: [real-line, real-line]
lean:
  type: "ℝ × ℝ"
  module: TopologyByExample.Spaces.Plane
forms:
  subject: the Euclidean plane
---
## Definition

The **Euclidean plane** is the product $\mathbb{R}^2 = \mathbb{R} \times \mathbb{R}$
of two copies of the [real line](../real-line/index.md). The open rectangles
$(a, b) \times (c, d)$ form a base.

Equivalently, the topology is that of the Euclidean metric
$d((x, y), (x', y')) = \sqrt{(x - x')^2 + (y - y')^2}$. Every open disc about a
point contains an open square about it, of half the side of the radius divided
by $\sqrt{2}$, and every open rectangle containing a point contains an open
disc about it, of radius the distance from the point to the rectangle's
boundary.

## Description

The plane inherits its properties from the line, whose properties pass to
products of nonempty spaces: it is completely metrizable, σ-compact, weakly
locally compact, path connected and locally path connected, since
[a product of two nonempty spaces is completely metrizable iff both factors are](../../theorems/product-completely-metrizable.md),
and likewise for
[σ-compactness](../../theorems/product-sigma-compact.md),
[weak local compactness](../../theorems/product-weakly-locally-compact.md),
[path connectedness](../../theorems/product-path-connected.md) and
[local path connectedness](../../theorems/product-locally-path-connected.md);
and it is not compact, since
[a product of two nonempty spaces is compact iff both factors are](../../theorems/product-compact.md). What distinguishes it from the line is how it behaves when points
are removed. [The plane with any one point removed is still path connected](results/punctured-plane-path-connected.md),
whereas the line falls apart, so
[the plane is not homeomorphic to the line](results/not-homeomorphic-to-line.md).
Identifying $(x, y)$ with $x + iy$,
[the plane is the complex plane](results/homeomorphic-to-complex-plane.md).
