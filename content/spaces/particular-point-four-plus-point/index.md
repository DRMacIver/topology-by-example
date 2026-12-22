---
name: 'Four-point particular point space with an isolated point'
aliases: []
construction:
  operator: sum
  args: [particular-point-four, one-point-space]
lean:
  type: "TopologyByExample.ClosedExtension (Fin 3) ⊕ Unit"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the disjoint sum of the four-point particular point space and a point'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [four-point particular point space](../particular-point-four/index.md) and the [one-point space](../one-point-space/index.md).

## Description

It is a finite [door space](../../theorems/sum-door-discrete.md) and not T₁, so [every homeomorphism has a fixed point](../../theorems/door-not-t1-implies-homeomorphism-fixed-point-property.md). It does not have [dimension at most one](../../theorems/sum-dim-at-most-one.md).
