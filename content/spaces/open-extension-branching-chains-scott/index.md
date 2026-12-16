---
name: Branching chains with a least element
construction:
  operator: open-extension
  args: [branching-chains-scott]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension TopologyByExample.BranchingChains.Point
  module: TopologyByExample.Spaces.General.Bundle06
forms:
  subject: the space of branching chains with a least element
---
## Definition

Adjoin a new least element to the [branching chains](../branching-chains-scott/index.md).
The [open extension](../../operators/open-extension.md) retains all
the original open sets and adds the whole enlarged space.

## Description

The new point has only the whole space as a neighbourhood, so the
space is [compact](../../theorems/open-extension-compact.md).
It retains the [Scott topology](../../theorems/open-extension-scott.md),
[sobriety](../../theorems/open-extension-sober.md) and
[coherence](../../theorems/open-extension-coherent.md).
It is neither [core-compact](../../theorems/open-extension-core-compact.md)
nor [Baire](../../theorems/open-extension-baire.md).
