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

Both summands are [$k$-Menger](../../properties/k-menger.md), and [so is their sum](k-menger.md). The first summand
makes the space [not $\sigma$-compact](../ladder-fan/sigma-compact.md), and the second makes it [not
$k$-Rothberger](../cell-fan/k-rothberger.md).
