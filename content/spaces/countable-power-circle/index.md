---
name: Countable power of the circle
aliases: [countable torus, infinite-dimensional torus]
construction:
  operator: countable-power
  args: [circle]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.GroupPowerCharts.torus_nontrivial}
  - {condition: isotopy-slh, status: lean, lean: TopologyByExample.ProductIsotopySLH.countableTorus_isotopySLH}
lean:
  type: "ℕ → Circle"
  module: TopologyByExample.Theorems.LeafBundle017
forms:
  subject: the countable power of the circle
---
## Definition

Take the [countable power](../../operators/countable-power.md) of the
[circle](../circle/index.md), with its product topology.

## Description

The circle is a path connected [topological group](../circle/admits-topological-group-structure.md)
with [one-dimensional charts](../circle/locally-one-euclidean.md).
Its countable power is therefore
[strongly locally homogeneous](../../theorems/countable-power-locally-euclidean-group-slh.md).
This compact connected Hausdorff space
[has a non-cut point](../../theorems/cut-point-space-implies-not-compact.md),
so it is also
[strongly 2-homogeneous](../../theorems/connected-t1-slh-not-cut-point-space-implies-strongly-2-homogeneous.md).

Every basic neighbourhood leaves infinitely many circle coordinates
unrestricted. The circle has
[infinite fundamental group](../circle/finite-fundamental-group.md),
so the power [fails semilocal simple connectivity](../../theorems/countable-power-semilocally-simply-connected.md).
