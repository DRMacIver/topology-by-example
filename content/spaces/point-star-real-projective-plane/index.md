---
name: Star of pointed projective planes
construction:
  operator: point-star
  args: [real-projective-plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.PointStar (TopologyByExample.RealProjectivePlane)
  module: TopologyByExample.Spaces.General.Bundle32
forms:
  subject: the star of pointed projective planes
---
## Definition

Form the [star of pointed copies](../../operators/point-star.md) of
the [real projective plane](../real-projective-plane/index.md).
Each point of the plane serves as the marked point on countably many
branches. The common hub specialises to every marked point.

## Description

The real projective plane is
[path connected](../real-projective-plane/path-connected.md) and
[rationally acyclic](../real-projective-plane/rationally-acyclic.md).
The star is [rationally acyclic](../../theorems/point-star-rationally-acyclic.md)
and [inherits](../../theorems/point-star-fixed-point-property.md) the
[fixed-point property of the plane](../real-projective-plane/fixed-point-property.md).

Each branch has [first integral homology of order two](../real-projective-plane/trivial-first-homology.md).
The [first integral homology](../../theorems/point-star-finite-generation.md)
and [fundamental group](../../theorems/point-star-finitely-generated-fundamental-group.md)
of the star therefore both fail to be finitely generated.
