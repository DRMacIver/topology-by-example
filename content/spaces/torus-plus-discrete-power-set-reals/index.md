---
name: "Torus plus discrete power set of the reals"
aliases: []
construction:
  operator: sum
  args: [torus, discrete-power-set-reals]
lean:
  type: "(Circle × Circle) ⊕ TopologyByExample.DiscreteSourceCardinalities.PowerSetReals"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: "the disjoint union of the torus and the discrete power set of the reals"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [torus](../torus/index.md) and the [discrete power set of the reals](../discrete-power-set-reals/index.md).

## Description

It is a locally compact, completely metrizable CW complex of cardinality $2^{\mathfrak{c}}$ containing a two-dimensional torus summand.
