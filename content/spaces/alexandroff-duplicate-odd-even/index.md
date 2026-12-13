---
name: Alexandroff duplicate of the odd–even topology
construction:
  operator: alexandroff-duplicate
  args: [odd-even]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate (ℕ × WithTopology Bool ⊤)
  module: TopologyByExample.Operators.CoreDuplicateTransfers
forms:
  subject: the Alexandroff duplicate of the odd–even topology
---
## Definition

The **Alexandroff duplicate of the odd–even topology** is the
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) $D(X)$ of
[the odd–even topology](../odd-even/index.md).

## Description

Although [the odd–even topology](../odd-even/index.md) is limit point compact, it is not
countably compact, so its Alexandroff duplicate is not
[limit point compact](../../theorems/alexandroff-duplicate-limit-point-compact.md).
