---
name: Spectrum of open sets of the countable power of the figure-eight
construction:
  operator: prime-open-filters
  args: [countable-power-figure-eight]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FigureEightSpectrum.Space
  module: TopologyByExample.Spaces.General.Bundle31
forms:
  subject: the spectrum of open sets of the countable power of the figure-eight
---
## Definition

Take the [space of prime filters of open sets](../../operators/prime-open-filters.md)
of the [countable power of the figure-eight](../countable-power-figure-eight/index.md).

## Description

This [spectral space](../../theorems/prime-open-filters-spectral.md) has
the [figure-eight as a retract](results/figure-eight.md). In particular
it cannot be strongly zero-dimensional, since this property
[passes to retracts](../../theorems/retract-strongly-zero-dimensional.md)
and would make the connected figure-eight
[totally separated](../../theorems/functionally-hausdorff-strongly-zero-dimensional-implies-totally-separated.md).
