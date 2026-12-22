---
name: 'Excluded point topology on three points and the discrete space of successors of countable limit ordinals'
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, discrete-ordinal-limit-successors]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: 'the disjoint sum of the excluded point topology on three points and the discrete space of successors of countable limit ordinals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on three points](../excluded-point-countable/index.md) and the [discrete space of successors of countable limit ordinals](../discrete-ordinal-limit-successors/index.md). The points of the first summand are $0$, $1$ and $p$, and its open sets are the whole summand and the sets that do not contain $p$.

## Description

The space has cardinality $\aleph_1$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [normal](../../theorems/sum-normal.md) and [not extremally disconnected](../../theorems/sum-extremally-disconnected.md).
