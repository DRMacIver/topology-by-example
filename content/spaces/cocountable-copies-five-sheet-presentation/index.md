---
name: Cocountable copies of the acyclic presentation complex
construction:
  operator: cocountable-copies
  args: [five-sheet-presentation]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.FivePresentation.copies_nonempty}
lean:
  type: TopologyByExample.CocountableCopies (TopologyByExample.Presentation.Five.Space)
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the space of cocountable copies of the acyclic presentation complex
---
## Definition

Take the space of [cocountable copies](../../operators/cocountable-copies.md)
of the [acyclic presentation complex with a five-sheeted cover](../five-sheet-presentation/index.md).

## Description

The original [acyclicity](../five-sheet-presentation/acyclic.md)
[persists](../../theorems/cocountable-copies-acyclic.md).
But [torsion in the original fundamental group](../five-sheet-presentation/torsion-free-fundamental-group.md)
forces [failure of semilocal simple connectivity](../../theorems/cocountable-copies-semilocally-simply-connected.md).
