---
name: "Cantor set plus rationals"
aliases: []
construction:
  operator: sum
  args: [cantor-set, rationals]
lean:
  type: "(ℕ → Bool) ⊕ ℚ"
  module: TopologyByExample.Spaces.CantorSet
forms:
  subject: "the disjoint union of the Cantor set and the rational numbers"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Cantor set](../cantor-set/index.md) and the [rational numbers](../rationals/index.md).

## Description

It is a zero-dimensional, linearly orderable, $\sigma$-compact, second-countable metrizable space of cardinality $\mathfrak{c}$ that is of second category (via the Cantor set summand) yet not Baire (via the rational summand).
