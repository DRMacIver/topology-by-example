---
name: Star of pointed acyclic presentation complexes
construction:
  operator: point-star
  args: [five-sheet-presentation]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.PointStar (TopologyByExample.Presentation.Five.Space)
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the star of pointed acyclic presentation complexes
---
## Definition

Form the [star of pointed copies](../../operators/point-star.md) of the
[acyclic presentation complex with a five-sheeted cover](../five-sheet-presentation/index.md).
Each point is marked on countably many branches, and the common hub
specialises to all the marked points.

## Description

[Acyclicity](../five-sheet-presentation/acyclic.md)
[passes to the star](../../theorems/point-star-acyclic.md).
Since the original fundamental group is
[nonabelian](../five-sheet-presentation/abelian-fundamental-group.md),
the fundamental group at the hub
[cannot be finitely generated](../../theorems/point-star-fundamental-group-at-hub.md).
