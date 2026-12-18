---
name: "Rationals plus single ultrafilter space"
aliases: []
construction:
  operator: sum
  args: [rationals, single-ultrafilter]
lean:
  type: "ℚ ⊕ TopologyByExample.SingleUltrafilter (Filter.hyperfilter ℕ)"
  module: TopologyByExample.Spaces.SingleUltrafilter
forms:
  subject: "the disjoint union of the rational numbers and the single ultrafilter space"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [rational numbers](../rationals/index.md) and the [single ultrafilter space](../single-ultrafilter/index.md).

## Description

It is a countable, fully normal space of second category that is neither scattered, nor sequential, nor anticompact.
