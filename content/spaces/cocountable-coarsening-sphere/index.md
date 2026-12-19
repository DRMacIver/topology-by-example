---
name: Cocountable coarsening of the sphere
construction:
  operator: cocountable-coarsening
  args: [sphere]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.Sphere.nonempty
    lean_proof: "TopologyByExample.Sphere.nonempty.map TopologyByExample.CocountableAt.mk"
lean:
  type: "TopologyByExample.CocountableCoarsening (Metric.sphere (0 : EuclideanSpace ℝ (Fin 3)) 1)"
  module: TopologyByExample.Operators.CocountableCoarsening
forms:
  subject: the cocountable coarsening of the sphere
---
## Definition

Choose a point $p$ of the [sphere](../sphere/index.md) $S^2$.
Give the sphere the [cocountable coarsening](../../operators/cocountable-coarsening.md)
at $p$. An open set of the sphere remains open if and only if it misses $p$
or has countable complement.

## Description

Since the sphere is [compact](../sphere/compact.md) and
[metrizable](../sphere/metrizable.md), its coarsening is
[compact](../../theorems/cocountable-coarsening-compact.md), has
[unique sequential limits](../../theorems/cocountable-coarsening-unique-sequential-limits.md)
and has [dimension at most one](../../theorems/cocountable-coarsening-dim-at-most-one.md).
The sphere is [not aspherical](../sphere/aspherical.md), so
[neither is its coarsening](../../theorems/cocountable-coarsening-aspherical.md).

The original sphere [admits a fixed-point-free map](../sphere/fixed-point-property.md).
Since it is [path connected](../sphere/path-connected.md), its coarsening has the
[fixed-point property](../../theorems/cocountable-coarsening-connected-fixed-point.md).
