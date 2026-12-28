---
name: Nowhere dense refinement of the countable complement extension
construction:
  operator: nowhere-dense-refinement
  args: [countable-complement-extension]
lean:
  type: TopologyByExample.AlphaCountableComplement.Space
  module: TopologyByExample.Spaces.AlphaCountableComplement
forms:
  subject: the refined countable complement extension
---
## Definition

Give $\mathbb R$ the
[countable complement extension topology](../countable-complement-extension/index.md)
and take its
[nowhere dense refinement](../../operators/nowhere-dense-refinement.md).
Thus a basic open set has the form $U\setminus(C\cup E)$,
where $U$ is Euclidean open, $C$ is countable and $E$ is nowhere
dense in the countable complement extension.

## Description

Like the original space, which is
[submetrizable](../countable-complement-extension/submetrizable.md)
and has [all countable sets closed](../countable-complement-extension/countable-sets-closed.md),
this space is
[submetrizable](../../theorems/nowhere-dense-refinement-submetrizable.md)
and [every countable subset is closed](../../theorems/nowhere-dense-refinement-countable-sets-closed.md).
It is also [nodec](../../theorems/nowhere-dense-refinement-nodec.md)
and [fails countable metacompactness](countably-metacompact.md).
