---
name: "Circle plus discrete reals"
aliases: []
construction:
  operator: sum
  args: [circle, discrete-reals]
lean:
  type: "Circle ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: "the disjoint union of the circle and the discrete reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [circle](../circle/index.md) and the [uncountable discrete space](../discrete-reals/index.md).

## Description

It is a non-separable, locally compact, completely metrizable CW complex of cardinality $\mathfrak{c}$ that is not zero-dimensional and has a discrete summand.
