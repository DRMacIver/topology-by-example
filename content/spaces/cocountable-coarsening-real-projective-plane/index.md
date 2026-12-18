---
name: Cocountable coarsening of the real projective plane
construction:
  operator: cocountable-coarsening
  args: [real-projective-plane]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.RealProjectivePlane.nonempty
    lean_proof: "TopologyByExample.RealProjectivePlane.nonempty.map TopologyByExample.CocountableAt.mk"
lean:
  type: TopologyByExample.CocountableCoarsening (TopologyByExample.RealProjectivePlane)
  module: TopologyByExample.Operators.CocountableCoarsening
forms:
  subject: the cocountable coarsening of the real projective plane
---
## Definition

Choose a point $p$ in the [real projective plane](../real-projective-plane/index.md).
Give the plane the [cocountable coarsening](../../operators/cocountable-coarsening.md)
at $p$. Retain every open set missing $p$ and exactly those open sets
containing $p$ whose complements are countable.

## Description

The original plane is [compact](../real-projective-plane/compact.md) and
[metrizable](../real-projective-plane/metrizable.md). Its coarsening is
[compact](../../theorems/cocountable-coarsening-compact.md), has
[unique sequential limits](../../theorems/cocountable-coarsening-unique-sequential-limits.md)
and has [dimension at most one](../../theorems/cocountable-coarsening-dim-at-most-one.md).

The original [fundamental group](../real-projective-plane/torsion-free-fundamental-group.md)
and [first integral homology group](../real-projective-plane/torsion-free-homology.md)
are both cyclic of order two. The coarsening preserves
[the fundamental group](../../theorems/cocountable-coarsening-homotopy-groups.md)
and [integral homology](../../theorems/cocountable-coarsening-homology.md).
Thus both groups still have torsion.
