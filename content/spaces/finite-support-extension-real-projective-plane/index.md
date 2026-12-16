---
name: Finite support extension of the real projective plane
construction:
  operator: finite-support-extension
  args: [real-projective-plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportExtension (TopologyByExample.RealProjectivePlane)
  module: TopologyByExample.Spaces.UltraconnectedSupports
forms:
  subject: the finite support extension of the real projective plane
---
## Definition

Form the [finite support extension](../../operators/finite-support-extension.md)
of the [real projective plane](../real-projective-plane/index.md), adjoining one vertex
for each finite subset, including the empty set.

## Description

Any two points have a common specialisation, so the space is
[ultraconnected](../../theorems/finite-support-extension-ultraconnected.md).
The original plane has
[nonzero first homology](../real-projective-plane/trivial-first-homology.md)
and [torsion in integral homology](../real-projective-plane/torsion-free-homology.md).
As the plane is a path connected metrizable surface, its inclusion
[embeds its homology in that of the extension](../../theorems/finite-support-extension-homology.md).
In particular the extension retains both
[nonzero first homology](../../theorems/finite-support-extension-trivial-first-homology.md)
and [torsion](../../theorems/finite-support-extension-torsion-free-homology.md).
