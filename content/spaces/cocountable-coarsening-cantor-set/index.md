---
name: Cocountable coarsening of the Cantor set
construction:
  operator: cocountable-coarsening
  args: [cantor-set]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.CocountableCoarsening (ℕ → Bool)"
  module: TopologyByExample.Operators.CocountableCoarsening
forms:
  subject: the cocountable coarsening of the Cantor set
---
## Definition

Choose a sequence $p$ in the [Cantor set](../cantor-set/index.md)
$\{0,1\}^{\mathbb N}$ and take the
[cocountable coarsening](../../operators/cocountable-coarsening.md) at $p$.
Every open set missing $p$ remains open. Those containing $p$ remain open
precisely when they have countable complement.

## Description

The Cantor set is compact and metrizable and has no isolated points.
Thus the coarsening is [compact](../../theorems/cocountable-coarsening-compact.md),
has [unique sequential limits](../../theorems/cocountable-coarsening-unique-sequential-limits.md)
and has the [fixed-point property](../../theorems/cocountable-coarsening-no-isolated-fixed-point.md).
It is therefore [connected](../../theorems/fixed-point-property-implies-connected.md).

The Cantor set is [totally disconnected](../../theorems/countable-power-totally-disconnected.md).
Consequently the coarsening has a
[dispersion point](../../theorems/cocountable-coarsening-dispersion-point.md)
and remains [totally path disconnected](../../theorems/cocountable-coarsening-totally-path-disconnected.md).
Since the Cantor set is [uncountable](../cantor-set/countable.md), the point $p$
is [the only point without a countable neighbourhood base](../../theorems/cocountable-coarsening-chosen-point.md).
