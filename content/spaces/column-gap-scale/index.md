---
name: Scale partition with column limits and empty initial layers
family: column-gaps
hypothesis: [partitions, empty-bottom]
order: 3
witness: {C: TopologyByExample.ColumnGap.scalePartition.cleared}
witness_proofs:
  partitions: TopologyByExample.ColumnGap.scalePartition.cleared_partitions TopologyByExample.ColumnGap.partitions_scale
  empty-bottom: TopologyByExample.ColumnGap.scalePartition.cleared_bottom
example: 'the partition of the regions below a scale with both initial layers replaced by empty sets'
example_name: the scale partition with column limits and empty initial layers
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnGapExamples
forms:
  subject: a scale partition space with column limits and empty initial layers
---
## Definition

Take a [two-sided gap space with column limits](../../families/column-gaps/index.md)
in which $A_0=B_0=\varnothing$ and $A_\alpha\cup B_\alpha=R_\alpha$
at each positive countable ordinal. For example,
[empty the initial layers](../../families/column-gaps/results/cleared.md)
of the [full scale partition](../../families/column-gaps/results/partition.md).

## Description

If [the bounding number is $\aleph_1$](../../axioms/bounding-number-aleph-one.md)
the space is [pseudocompact](pseudocompact.md) but
[not countably compact](../../families/column-gaps/values/not-countably-compact.md).
If the bounding number exceeds $\aleph_1$, pseudocompactness fails
and the space is [pseudonormal](pseudonormal.md) and
[countably paracompact](countably-paracompact.md).
