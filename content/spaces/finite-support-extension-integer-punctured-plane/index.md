---
name: Finite support extension of the integer-punctured plane
construction:
  operator: finite-support-extension
  args: [integer-punctured-plane]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteSupportExtension (TopologyByExample.IntegerPuncturedPlane.Space)
  module: TopologyByExample.Spaces.UltraconnectedSupports
forms:
  subject: the finite support extension of the integer-punctured plane
---
## Definition

Form the [finite support extension](../../operators/finite-support-extension.md)
of the [integer-punctured plane](../integer-punctured-plane/index.md), adjoining one vertex
for each finite subset, including the empty set.

## Description

Any two points have a common specialisation, so the space is
[ultraconnected](../../theorems/finite-support-extension-ultraconnected.md).
The original plane with its punctures is a path connected metrizable surface
whose [total homology is not finitely generated](../integer-punctured-plane/finitely-generated-homology.md).
The inclusion [embeds this homology](../../theorems/finite-support-extension-homology.md)
in that of the extension, so the latter also
[fails finite generation](../../theorems/finite-support-extension-finitely-generated-homology.md).
