---
name: Diamond ladder fan plus cell fan
construction:
  operator: sum
  args: [ladder-fan, cell-fan]
requires: [diamond]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.LadderFan.Space required_pos_diamond ⊕ TopologyByExample.CellLadders.Space required_pos_diamond
  module: TopologyByExample.Spaces.LadderFanSum
forms:
  subject: the disjoint union of the diamond ladder fan and the cell fan
---
## Definition

Assume [diamond](../../axioms/diamond.md). The space is the [disjoint sum](../../operators/sum.md) of the
[diamond ladder fan](../ladder-fan/index.md) and the [cell fan](../cell-fan/index.md).

## Description

The diamond ladder fan is [$k$-Rothberger](../ladder-fan/k-rothberger.md) and hence
[$k$-Menger](../../theorems/k-rothberger-implies-k-menger.md). The cell fan is [$k$-Menger](../cell-fan/k-menger.md), and
[so is the sum](k-menger.md). The sum is not $\sigma$-compact, since the ladder fan is [not
$\sigma$-compact](../ladder-fan/sigma-compact.md) and [$\sigma$-compactness passes to
summands](../../theorems/sum-sigma-compact.md). It is not $k$-Rothberger, since the cell fan is [not
$k$-Rothberger](../cell-fan/k-rothberger.md) and [this property passes to
summands](../../theorems/sum-target-selection-reflection.md).
