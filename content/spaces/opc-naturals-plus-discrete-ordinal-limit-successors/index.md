---
name: 'Convergent sequence and the discrete space of successors of countable limit ordinals'
aliases: []
construction:
  operator: sum
  args: [opc-discrete-naturals, discrete-ordinal-limit-successors]
lean:
  type: "OnePoint ℕ ⊕ TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: 'the disjoint sum of a convergent sequence and the discrete space of successors of countable limit ordinals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [one-point compactification $\mathbb N \cup \{\infty\}$ of the discrete natural numbers](../opc-discrete-naturals/index.md) and the [discrete space of successors of countable limit ordinals](../discrete-ordinal-limit-successors/index.md).

## Description

The space has cardinality $\aleph_1$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [metrizable](../../theorems/sum-metrizable.md), [locally countable](../../theorems/sum-locally-countable.md) and [weakly locally compact](../../theorems/sum-weakly-locally-compact.md).
