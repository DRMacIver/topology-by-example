---
name: Sum of a point and the acyclic presentation complex with a five-sheeted cover
construction:
  operator: sum
  args: [one-point-space, five-sheet-presentation]
lean:
  type: Unit ⊕ TopologyByExample.Presentation.Five.Space
  module: TopologyByExample.Spaces.LeafBundle001
forms:
  subject: the sum of a point and the acyclic presentation complex
---
## Definition

Take the [disjoint sum](../../operators/sum.md) of a
[point](../one-point-space/index.md) and the
[acyclic presentation complex with a five-sheeted cover](../five-sheet-presentation/index.md).

## Description

The extra point can serve as the unit of an
[H-space structure](../../theorems/sum-h-space.md). On pairs of points
in the complex use projection onto the first coordinate. The four
products of summands are clopen, so this multiplication is continuous.

The complex is [acyclic](../five-sheet-presentation/acyclic.md), so the
sum has [torsion-free homology](../../theorems/sum-torsion-free-homology.md).
At a basepoint in the complex the
[fundamental group still contains torsion](../../theorems/sum-torsion-free-fundamental-group.md),
inherited from the [complex](../five-sheet-presentation/torsion-free-fundamental-group.md).
