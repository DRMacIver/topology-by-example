---
name: Lexicographic product of the unit interval and the Cantor set
aliases: [Lexicographic interval times Cantor set]
construction: base
conditions:
  - condition: nonempty
    status: lean
    lean: TopologyByExample.LexicographicIntervalCantor.nonempty
  - condition: nontrivial
    status: lean
    lean: TopologyByExample.LexicographicIntervalCantor.nontrivial
lean:
  type: TopologyByExample.LexicographicIntervalCantor.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
forms:
  subject: the lexicographic product of the unit interval and the Cantor set
---
## Definition

Let $I = [0, 1]$ and let $C \subseteq [0, 1]$ be the middle-thirds Cantor set, each with its usual linear order. The **lexicographic product of the unit interval and the Cantor set** is $I \times C$ equipped with the lexicographic linear order and its order topology.

## Description

Because both $I$ and $C$ are complete bounded linear orders, $I \times_{\mathrm{lex}} C$ is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), and [linearly orderable](../../properties/linearly-orderable.md). Every pair of distinct points is separated by a gap in some Cantor fibre, so the space is [zero-dimensional](../../properties/zero-dimensional.md). It is [first countable](../../properties/first-countable.md) of [weight at most continuum](../../properties/weight-at-most-c.md), yet [not scattered](../../properties/scattered.md) and fails the [countable chain condition](../../properties/countable-chain-condition.md).
