---
name: "Convergent sequence plus discrete reals"
aliases: []
construction:
  operator: sum
  args: [opc-discrete-naturals, discrete-reals]
lean:
  type: "OnePoint ℕ ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: "the disjoint union of a convergent sequence and the discrete reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [one-point compactification of the discrete natural numbers](../opc-discrete-naturals/index.md) and the [uncountable discrete space](../discrete-reals/index.md).

## Description

It is a locally compact, scattered, completely metrizable, zero-dimensional space of cardinality $\mathfrak{c}$ that is not discrete.
