---
name: Suslin double arrow
aliases: [Split Suslin interval]
construction: base
requires: [binary-souslin-tree]
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.SuslinDoubleArrow.Conditional.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.SuslinDoubleArrow.Conditional.nontrivial
lean:
  type: TopologyByExample.SuslinDoubleArrow.ConditionalSpace required_pos_binary_2d_souslin_2d_tree
  module: TopologyByExample.Spaces.CompactHausdorffBatch4Independence
forms:
  subject: the Suslin double arrow
---
## Definition

Assume [that a normal binary Souslin tree exists](../../axioms/binary-souslin-tree.md), and let $S = [a, b]$ be the resulting [compact Suslin interval](../compact-suslin-interval/index.md). The **Suslin double arrow** is the closed subspace $(S \times \{0, 1\}) \setminus \{(a, 0), (b, 1)\}$ equipped with the lexicographic linear order and its order topology.

## Description

Like the ordinary double arrow over $[0, 1]$, splitting every interior point of $S$ into a lower and upper copy yields a [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [linearly orderable](../../properties/linearly-orderable.md), [zero-dimensional](../../properties/zero-dimensional.md), [first-countable](../../properties/first-countable.md), [perfectly normal](../../properties/perfectly-normal.md) space satisfying the [countable chain condition](../../properties/countable-chain-condition.md), yet [not separable](../../properties/separable.md) and [not scattered](../../properties/scattered.md).
