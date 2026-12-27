---
name: The finite-subset order with paired leaves and a least point
construction:
  operator: open-extension
  args: [paired-leaf-order]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.OpenExtension (TopologyByExample.FiniteSubsetOrder.LeafPairs.Node TopologyByExample.FiniteSubsetOrder.LeafPairs.Base)
  module: TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Repair
forms:
  subject: the finite-subset order with paired leaves and a least point
---
## Definition

Adjoin a least point to the [finite-subset order with paired leaves](../paired-leaf-order/index.md)
and take the upper sets as open sets. This is the
[open extension](../../operators/open-extension.md), since the only open
set containing the new point is the enlarged space.

## Description

The new point makes the space [compact](../../theorems/open-extension-compact.md)
and [is fixed by every homeomorphism](../../theorems/open-extension-hfpp.md).
There are [ten orbits](results/ten-orbits.md), and the homeomorphism group
[remains torsion](../../theorems/open-extension-torsion-homeo.md).
Since the original space is [semiregular](../paired-leaf-order/semiregular.md)
and has [no focal point](../paired-leaf-order/has-focal-point.md),
the extension is [semiregular](../../theorems/open-extension-semiregular-focal.md).
The [failure of coherence](../paired-leaf-order/coherent.md)
[passes to the extension](../../theorems/open-extension-coherent.md).
