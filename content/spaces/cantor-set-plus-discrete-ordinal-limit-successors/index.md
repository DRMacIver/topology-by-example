---
name: 'Cantor set plus discrete space of cardinality $\aleph_1$'
aliases: []
construction:
  operator: sum
  args: [cantor-set, discrete-ordinal-limit-successors]
lean:
  type: "(ℕ → Bool) ⊕ TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: "the disjoint union of the Cantor set and the discrete space of successors of countable limit ordinals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Cantor set](../cantor-set/index.md) and the [successors of countable limit ordinals](../discrete-ordinal-limit-successors/index.md).

## Description

It is a non-separable, locally compact, completely metrizable, zero-dimensional space of cardinality $\mathfrak{c}$ that is not scattered.
