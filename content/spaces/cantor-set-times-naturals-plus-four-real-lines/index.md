---
name: "Product of Cantor set and discrete naturals plus four real lines"
aliases: []
construction:
  operator: sum
  args: [cantor-set-times-naturals, four-real-lines]
lean:
  type: "((ℕ → Bool) × ℕ) ⊕ ((ℝ ⊕ ℝ) ⊕ (ℝ ⊕ ℝ))"
  module: TopologyByExample.Spaces.ClosureComplementComplement
forms:
  subject: "the disjoint union of the product of the Cantor set with the discrete natural numbers and four real lines"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [product of the Cantor set and the discrete natural numbers](../cantor-set-times-naturals/index.md) and the [sum of four real lines](../four-real-lines/index.md).

## Description

It is a locally compact, linearly orderable Polish space that is neither zero-dimensional nor locally connected everywhere with isolated-free zero-dimensional clopen part.
