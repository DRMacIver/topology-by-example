---
name: Scale partition with column limits and an infinite initial left layer
family: column-gaps
hypothesis: [partitions, infinite-bottom]
order: 2
witness: {C: TopologyByExample.ColumnGap.scalePartition}
witness_proofs:
  partitions: TopologyByExample.ColumnGap.partitions_scale
  infinite-bottom: TopologyByExample.ColumnGap.infinite_bottom
example: 'the partition of the regions below a scale at all countable ordinals, including zero'
example_name: the full scale partition with column limits
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnGapExamples
forms:
  subject: a scale partition space with column limits and an infinite initial left layer
---
## Definition

Take a [two-sided gap space with column limits](../../families/column-gaps/index.md)
in which $A_0$ is infinite and $A_\alpha\cup B_\alpha=R_\alpha$ at each
positive countable ordinal. The
[partition of the scale regions](../../families/column-gaps/results/partition.md)
at every countable ordinal is one such example.

## Description

The infinite first layer rules out
[pseudocompactness](../../families/column-gaps/values/not-pseudocompact-initial.md).
The space is [pseudonormal](pseudonormal.md) and
[countably paracompact](countably-paracompact.md) exactly when
[the bounding number exceeds $\aleph_1$](../../axioms/bounding-number-aleph-one.md).
