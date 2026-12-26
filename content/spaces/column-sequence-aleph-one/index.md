---
name: Moore spaces with sequences over compact columns and $\aleph_1$ tips
family: column-sequences
hypothesis: [aleph-one]
order: 2
witness:
  I: TopologyByExample.OmegaOne
  A: TopologyByExample.ColumnSequences.truncated
witness_proofs:
  aleph-one: TopologyByExample.ColumnSequences.mk_index
example: 'the sequences recording the first $\omega_1$ entries of a dominating list of length $\mathfrak d$'
example_name: the space from a truncated dominating list
construction: base
lean:
  module: TopologyByExample.Spaces.ColumnSequenceExamples
forms:
  subject: a Moore space with sequences over compact columns and $\aleph_1$ tips
---
## Definition

Take [sequences over compact columns](../../families/column-sequences/index.md)
with $\aleph_1$ labels. For a particular example list a
[dominating family](../../axioms/dominating-number-aleph-one.md) of
functions from $\mathbb N$ to $\mathbb N$ in order type $\mathfrak d$.
Retain its first $\omega_1$ functions $(f_i)_{i<\omega_1}$ as heights.

For each $i$ enumerate $\{j:j\le i\}$ as $e_i(0),e_i(1),\ldots$,
allowing repetitions. The position of the $n$th term of sequence $i$ is
$$
p_i(n)=\big(f_{e_i(0)}(n),\ldots,f_{e_i(n-1)}(n)\big).
$$
Thus the positions record progressively more of the heights at earlier
indices.

## Description

All these spaces have [cardinality $\aleph_1$](../../families/column-sequences/values/cardinality-aleph-one.md).
When [$\mathfrak b>\aleph_1$](../../axioms/bounding-number-aleph-one.md)
they are all [metrizable](../../families/column-sequences/results/metrizability.md)
by the [bound on small families](../../families/column-sequences/results/small.md).

When [$\mathfrak d=\aleph_1$](../../axioms/dominating-number-aleph-one.md),
the particular list above is still dominating after truncation.
The [recorded heights](../../theorems/column-sequence-domination.md)
give a [collectionwise Hausdorff](../../families/column-sequences/results/collectionwise-hausdorff.md)
space with [property D](../../families/column-sequences/results/property-d.md).
It is [σ-discrete](../../families/column-sequences/results/discrete-cover.md)
and fails [pseudonormality](pseudonormal.md),
[normality](normal.md) and [countable paracompactness](countably-paracompact.md).
The [compact columns and the individual tips](../../families/column-sequences/results/compact-expansions.md)
form a discrete family without pairwise disjoint open expansions.
