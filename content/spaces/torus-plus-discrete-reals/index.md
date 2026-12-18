---
name: "Torus plus discrete reals"
aliases: []
construction:
  operator: sum
  args: [torus, discrete-reals]
lean:
  type: "(Circle × Circle) ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: "the disjoint union of the torus and the discrete reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [torus](../torus/index.md) and the [uncountable discrete space](../discrete-reals/index.md).

## Description

It is a non-separable, locally compact, completely metrizable CW complex of cardinality $\mathfrak{c}$ containing a two-dimensional torus summand.
