---
name: Rationals plus sequential fan
aliases: []
construction:
  operator: sum
  args: [rationals, sequential-fan]
lean:
  type: ℚ ⊕ TopologyByExample.SequentialFan
  module: TopologyByExample.Spaces.SequentialFan
forms:
  subject: the disjoint union of the rational numbers and the sequential fan
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers](../rationals/index.md) and the [sequential fan](../sequential-fan/index.md).

## Description

It is a countable, fully normal, Fréchet–Urysohn space that is neither first countable (because of the sequential fan summand) nor scattered or second category (because of the rational summand).
