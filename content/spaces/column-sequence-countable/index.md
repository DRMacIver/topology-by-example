---
name: Countable Moore spaces with arbitrarily high infinite levels in a column
family: column-sequences
hypothesis: [countable, infinite-levels]
order: 1
witness:
  I: ℕ × ℕ
  A: TopologyByExample.ColumnSequences.Data.repeated
witness_proofs:
  infinite-levels: TopologyByExample.ColumnSequences.Data.repeated_not_finiteLevels
example: 'the positions $p_{(r,s)}(n)=0$ and heights $h_{(r,s)}(n)=r$ for $(r,s)\in\mathbb N^2$'
example_name: the space with infinitely repeated constant heights
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnSequenceExamples
forms:
  subject: a countable Moore space with arbitrarily high infinite levels in a column
---
## Definition

Take [sequences over compact columns](../../families/column-sequences/index.md)
with countably many labels and a column in which infinite levels occur at
arbitrarily large heights. For example, label the sequences by
$(r,s)\in\mathbb N^2$, put all positions at zero, and use the constant
height $r$ for label $(r,s)$. Varying $s$ gives infinitely many terms
at each height of every column.

## Description

The space is [countable](../../families/column-sequences/values/countable.md)
and [metrizable](../../families/column-sequences/results/metrizability.md)
since the countably many heights have a
[common eventual bound](../../families/column-sequences/results/small.md).
Those infinite levels prevent
[local compactness](../../families/column-sequences/results/compact-neighbourhoods.md).
