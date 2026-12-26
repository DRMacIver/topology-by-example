---
name: Non-collectionwise Hausdorff Moore spaces with sequences over compact columns and $\mathfrak c$ tips
family: column-sequences
hypothesis: [continuum, failed-separation]
order: 4
witness:
  I: ℕ → ℕ
  A: TopologyByExample.ColumnSequences.Data.universal
witness_proofs:
  continuum: TopologyByExample.ColumnSequences.Data.mk_functions
  failed-separation: TopologyByExample.ColumnSequences.Data.universal_not_finiteTest
example: 'all functions from $\mathbb N$ to $\mathbb N$ as heights, with all positions zero'
example_name: the space with all height functions at position zero
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnSequenceExamples
forms:
  subject: a non-collectionwise Hausdorff Moore space with sequences over compact columns and $\mathfrak c$ tips
---
## Definition

Take [sequences over compact columns](../../families/column-sequences/index.md)
with continuum many labels such that some finite selection fails the
avoidance condition. For example, label the sequences by all functions
$f:\mathbb N\to\mathbb N$ and take heights $h_f=f$ and positions
$p_f(n)=0$. Choosing $D_n=\{0\}$ forces
[a common eventual bound](../../families/column-sequences/results/zero-positions.md)
if avoidance holds. Any proposed bound $g$ is exceeded at every index
by the height function $n\mapsto g(n)+1$.

## Description

The space is [not collectionwise Hausdorff](../../families/column-sequences/values/not-collectionwise-hausdorff.md)
and fails [property D](../../families/column-sequences/results/property-d.md).
It is [locally metrizable](../../families/column-sequences/values/locally-metrizable.md)
but [not metrizable](../../families/column-sequences/values/not-metrizable.md).
