---
name: Countable power of the figure-eight
construction:
  operator: countable-power
  args: [figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.FigureEightSpectrum.nontrivial_power}
lean:
  type: "ℕ → TopologyByExample.FigureEight"
  module: TopologyByExample.Spaces.General.Bundle31
forms:
  subject: the countable power of the figure-eight
---
## Definition

Take the [countable power](../../operators/countable-power.md) of
the [figure-eight](../figure-eight/index.md), with the product topology.

## Description

The figure-eight contains a path between distinct points, so this power
[has infinite covering dimension](../../theorems/countable-power-closed-arc-dimension.md).
Its fundamental groups are
[nonabelian at some basepoint](../../theorems/countable-power-abelian-fundamental-group.md)
because [the same holds for the figure-eight](../figure-eight/abelian-fundamental-group.md).
As a compact Hausdorff space it is a
[retract](../../theorems/prime-open-filters-retraction.md) of the
[spectrum of its open sets](../figure-eight-spectrum/index.md).
