---
name: Helly space modulo the double arrow
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: TopologyByExample.HellyModDoubleArrow.nonempty
- condition: nontrivial
  status: lean
  lean: TopologyByExample.HellyModDoubleArrow.nontrivial
lean:
  type: TopologyByExample.HellyModDoubleArrow.Space
  module: TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins
references:
- source: steen-seebach-2e
  locator: Space 107 (Helly space)
forms:
  subject: the quotient of Helly space by its embedded double arrow
---
## Definition

Let $H$ be [Helly space](../helly-space/index.md), consisting of all nondecreasing functions $[0, 1] \to [0, 1]$ with the pointwise topology, and let $F = H \cap \{0, 1\}^{[0, 1]}$ be the closed copy of the [double arrow](../double-arrow/index.md) formed by the $\{0, 1\}$-valued nondecreasing functions. The **quotient of Helly space by its embedded double arrow** is the closed-set quotient $H / F$ obtained by collapsing $F$ to a single point.

## Description

This space is [compact](../../properties/compact.md), [Hausdorff](../../properties/t2.md), [connected](../../properties/connected.md), [separable](../../properties/separable.md), [Fréchet–Urysohn](../../properties/frechet-urysohn.md), of [cardinality at most continuum](../../properties/cardinality-at-most-c.md), and of [weight at most continuum](../../properties/weight-at-most-c.md), yet is [not first countable](../../properties/first-countable.md), [not hereditarily separable](../../properties/hereditarily-separable.md), and [not completely normal](../../properties/completely-normal.md).
