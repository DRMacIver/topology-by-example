---
name: Countably many chains with a common bottom and top
construction:
  operator: open-extension
  args: [many-chains-top-scott]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop
  module: TopologyByExample.Spaces.General.Bundle02
forms:
  subject: countably many chains with a common bottom and top
---
## Definition

Adjoin a least element to [countably many chains with a common top](../many-chains-top-scott/index.md).
Take the [open extension](../../operators/open-extension.md), keeping
all the old open sets and adding the whole enlarged space.

## Description

Only the whole space is a neighbourhood of the new point, so this
space is [compact](../../theorems/open-extension-compact.md).
It retains the [Scott topology](../../theorems/open-extension-scott.md),
[sobriety](../../theorems/open-extension-sober.md),
[coherence](../../theorems/open-extension-coherent.md) and the
[Baire property](../../theorems/open-extension-baire.md), as well as
the [failure of core-compactness](../../theorems/open-extension-core-compact.md).
