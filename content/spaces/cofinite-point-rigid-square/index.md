---
name: Cofinite-point extension of the rigid square
construction:
  operator: cofinite-point
  args: [rigid-square]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: inseparable-point, status: lean, lean: TopologyByExample.rigidSquare_inseparable}
lean:
  type: TopologyByExample.CofinitePoint TopologyByExample.RigidSquare
  module: TopologyByExample.Spaces.InseparablePointExamples
forms:
  subject: the cofinite-point extension of the rigid square
---
## Definition

Adjoin a point $p$ to the [rigid square](../rigid-square/index.md)
by the [cofinite-point construction](../../operators/cofinite-point.md).
The old space is open and the neighbourhoods of $p$ are the cofinite
sets containing it.

## Description

The extension is [compact](../../theorems/cofinite-point-compact.md).
Every neighbourhood of $p$ meets every nonempty open subset of the
square. This distinguishes $p$ from the other points, and the extension
is [rigid](../../theorems/cofinite-point-homeo-rigid.md).
