---
name: Alexandroff duplicate of the indiscrete real line
construction:
  operator: alexandroff-duplicate
  args: [indiscrete-reals]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate (WithTopology ℝ ⊤)
  module: TopologyByExample.Operators.CoreDuplicateTransfers
forms:
  subject: the Alexandroff duplicate of the indiscrete real line
---
## Definition

The **Alexandroff duplicate of the indiscrete real line** is the
[Alexandroff duplicate](../../operators/alexandroff-duplicate.md) $D(X)$ of
[the indiscrete real line](../indiscrete-reals/index.md).

## Description

Although [the indiscrete real line](../indiscrete-reals/index.md) is first countable, its
Alexandroff duplicate is [not first countable](first-countable.md), showing that the T₁
assumption in
[first countability of an Alexandroff duplicate](../../theorems/alexandroff-duplicate-first-countable.md)
cannot be dropped.
