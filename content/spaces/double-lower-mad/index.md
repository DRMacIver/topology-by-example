---
name: Double lower Vietoris extension of the Noetherian MAD space
construction:
  operator: double-lower
  args: [noetherian-mad]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.DoubleLower TopologyByExample.NoetherianMAD.Space
  module: TopologyByExample.Theorems.DoubleLower
forms:
  subject: the double lower Vietoris extension of the Noetherian MAD space
---
## Definition

Take the [double lower Vietoris extension](../../operators/double-lower.md)
of the [Noetherian space of a maximal almost disjoint family](../noetherian-mad/index.md).
Each of the two open sheets is a copy of the
[private extension of the finite lower hyperspace](../lower-mad-private/index.md).
A neighbourhood of a base point $x$ includes the point corresponding to
$\{x\}$ in each sheet.

## Description

The base is closed and [fails sequentiality](../noetherian-mad/sequential.md).
This [forces failure of sequentiality](../../theorems/double-lower-sequential.md)
in the extension. On the other hand, every subset of the base is
[compact](../noetherian-mad/noetherian.md), so the base is locally
compact and coherent. The extension retains
[local compactness](../../theorems/double-lower-locally-compact.md)
and [coherence](../../theorems/double-lower-coherent.md) and is
[semiregular](../../theorems/double-lower-semiregular.md).
