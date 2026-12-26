---
name: Locally compact Moore spaces with sequences over compact columns and $\mathfrak c$ tips
family: column-sequences
hypothesis: [continuum, finite-levels]
order: 3
witness:
  I: ℕ → Bool
  A: TopologyByExample.ColumnSequences.Data.flat
witness_proofs:
  continuum: TopologyByExample.ColumnSequences.Data.mk_binary
  finite-levels: TopologyByExample.ColumnSequences.Data.flat_finiteLevels
example: 'binary sequences as labels, with all positions and heights zero'
example_name: the space of continuum many sequences at height zero
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnSequenceExamples
forms:
  subject: a locally compact Moore space with sequences over compact columns and $\mathfrak c$ tips
---
## Definition

Take [sequences over compact columns](../../families/column-sequences/index.md)
with continuum many labels such that in every column all sufficiently
high levels are finite. For example, use the binary sequences as labels
and put every term at position zero and height zero.

## Description

The [level condition](../../families/column-sequences/results/compact-neighbourhoods.md)
is exactly local compactness. It gives
[countable bands](../../families/column-sequences/values/locally-countable.md)
and hence a [common eventual bound](../../families/column-sequences/results/countable-bands.md),
so the space is [metrizable](../../families/column-sequences/results/metrizability.md).
Its [tips](../../families/column-sequences/values/closed-discrete-continuum.md)
form a closed discrete set of cardinality continuum.
