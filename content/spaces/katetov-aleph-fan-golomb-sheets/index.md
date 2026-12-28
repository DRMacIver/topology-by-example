---
name: Katětov extension of the Golomb sheets labelled by fans of increasing cardinality
construction:
  operator: katetov-extension
  args: [aleph-fan-golomb-sheets]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlephFans.extension_nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlephFans.extension_nontrivial}
lean:
  type: TopologyByExample.KatetovExtension TopologyByExample.AlephFans.Sheets
  module: TopologyByExample.Spaces.AlephFanSheets
forms:
  subject: the Katětov extension of the Golomb sheets labelled by fans of increasing cardinality
---
## Definition

Take the [Katětov extension](../../operators/katetov-extension.md)
of the [Golomb sheets labelled by fans of increasing cardinality](../aleph-fan-golomb-sheets/index.md).

## Description

The original space has
[countable closed pseudocharacter](../aleph-fan-golomb-sheets/countable-closed-pseudocharacter.md),
so is [Hausdorff](../../theorems/countable-closed-pseudocharacter-implies-t2.md).
The extension is therefore [H-closed](../../theorems/katetov-extension-h-closed.md).
It [inherits](../../theorems/katetov-extension-superconnected.md)
[superconnectedness](../aleph-fan-golomb-sheets/superconnected.md).
The least neighbourhood sizes at the roots over $1$ still
distinguish [infinitely many orbits](finitely-many-orbits.md).
