---
name: Two-sided gap space with column limits and a common cutoff
family: column-gaps
hypothesis: [bounded]
order: 1
witness: {C: TopologyByExample.ColumnGap.groundRow TopologyByExample.TwoSidedGap.towerPartition}
witness_proofs:
  bounded: TopologyByExample.ColumnGap.bounded_groundRow TopologyByExample.TwoSidedGap.towerPartition
example: 'the gap partition of the shifted tower complements placed in the row of height zero'
example_name: the gap in a single row with column limits
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnGapExamples
forms:
  subject: a two-sided gap space with column limits and a common cutoff
---
## Definition

Take a [two-sided gap space with column limits](../../families/column-gaps/index.md)
whose layer increments admit a common cutoff. For example, take the
[gap partition of shifted tower complements](../../families/two-sided-gaps/results/partition.md)
and [place it in the row of height zero](../../families/column-gaps/results/ground.md).

## Description

This gives a [pseudonormal](../../families/column-gaps/values/pseudonormal.md)
and [countably paracompact](../../families/column-gaps/values/countably-paracompact.md)
space that is [not normal](../../families/column-gaps/values/not-normal.md).
The graph of the cutoff prevents
[pseudocompactness](../../families/column-gaps/values/not-pseudocompact-bounded.md).
