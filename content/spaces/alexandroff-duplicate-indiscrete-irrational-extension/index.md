---
name: Alexandroff duplicate of the indiscrete irrational extension of the real line
construction:
  operator: alexandroff-duplicate
  args: [indiscrete-irrational-extension]
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.AlexandroffDuplicate.nontrivial}
lean:
  type: TopologyByExample.AlexandroffDuplicate TopologyByExample.IndiscreteIrrationalExtension
  module: TopologyByExample.Operators.CoreDuplicateTransfers
forms:
  subject: the Alexandroff duplicate of the indiscrete irrational extension of the real line
---
## Definition

The **Alexandroff duplicate of the indiscrete irrational extension of the real line** is
the [Alexandroff duplicate](../../operators/alexandroff-duplicate.md) $D(X)$ of
[the indiscrete irrational extension of the real line](../indiscrete-irrational-extension/index.md).

## Description

Although [the indiscrete irrational extension of the real line](../indiscrete-irrational-extension/index.md)
is [not semiregular](../indiscrete-irrational-extension/semiregular.md), its Alexandroff
duplicate is [semiregular](semiregular.md), showing that semiregularity does not pass
from an Alexandroff duplicate to its underlying space.
