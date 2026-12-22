---
name: Diamond ladder fan plus rationals
construction:
  operator: sum
  args: [ladder-fan, rationals]
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LadderFan.Space required_pos_diamond ⊕ ℚ
  module: TopologyByExample.Spaces.LadderFanSum
forms:
  subject: the disjoint union of the diamond ladder fan and the rationals
---
## Definition

Assume [diamond](../../axioms/diamond.md). The space is the [disjoint sum](../../operators/sum.md) of the
[diamond ladder fan](../ladder-fan/index.md) and the [space of rational numbers](../rationals/index.md).

## Description

The space is [$k$-Lindelöf](k-lindelof.md). It is not $\sigma$-compact, since the ladder fan is [not
$\sigma$-compact](../ladder-fan/sigma-compact.md) and [$\sigma$-compactness passes to
summands](../../theorems/sum-sigma-compact.md).
