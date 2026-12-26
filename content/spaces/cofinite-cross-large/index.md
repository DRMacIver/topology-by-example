---
name: Cofinite grid with continuum many rows and columns
aliases: [cofinite cross topology on the real plane]
family: cofinite-crosses
hypothesis: [continuum-columns, large-rows, at-most-continuum-rows]
hypothesis_phrase: '$A$ and $B$ both have cardinality $\mathfrak c$'
witness: {A: ℝ, B: ℝ}
witness_proofs:
  continuum-columns: Cardinal.mk_real
  large-rows: Cardinal.mk_real.ge
  at-most-continuum-rows: Cardinal.mk_real.le
example: 'the reals for both sets of labels'
example_name: the cofinite cross topology on the real plane
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.CofiniteCrosses
forms:
  subject: the cofinite grid with continuum many rows and columns
---
## Definition

Take two sets of cardinality $\mathfrak c$, give each the
cofinite topology and take their product set with the
[cross topology](../../families/cofinite-crosses/index.md).
For instance, take $\mathbb R\times\mathbb R$ with a set open exactly
when it meets every horizontal or vertical line in either the empty set
or a cofinite subset of that line.

## Description

Every open set is [injectively path connected](../../families/cofinite-crosses/results/open-injective-paths.md).
The space is [separable](../../families/cofinite-crosses/values/separable.md)
and [Baire](../../families/cofinite-crosses/values/baire.md),
but [not Lindelöf](../../families/cofinite-crosses/values/not-lindelof.md).
In the example on the real plane, the diagonal itself is an
[uncountable closed discrete subset](../../families/cofinite-crosses/results/matching.md).
