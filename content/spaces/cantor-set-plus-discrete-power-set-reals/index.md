---
name: "Cantor set plus discrete power set of the reals"
aliases: []
construction:
  operator: sum
  args: [cantor-set, discrete-power-set-reals]
lean:
  type: "(ℕ → Bool) ⊕ TopologyByExample.DiscreteSourceCardinalities.PowerSetReals"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: "the disjoint union of the Cantor set and the discrete power set of the reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Cantor set](../cantor-set/index.md) and the [discrete power set of the reals](../discrete-power-set-reals/index.md).

## Description

It is a locally compact, completely metrizable, zero-dimensional space of cardinality $2^{\mathfrak{c}}$ that is not scattered.
