---
name: 'A σ-discrete collectionwise Hausdorff Moore space with a discrete compact family lacking disjoint expansions'
kind: general
status: lean
axioms: [dominating-number-aleph-one]
lean: TopologyByExample.ColumnSequences.separation_example
references:
  - source: van-douwen-wage-1979-small-subsets
    locator: 'Examples 1.1 and 1.2, pp. 103–104, and Lemma 3.2, p. 106'
    note: 'The examples in the paper use P(c). The variation here uses compact columns and a dominating list.'
---
## Statement

Suppose [$\mathfrak d=\aleph_1$](../axioms/dominating-number-aleph-one.md).
The [space from a truncated dominating list](../spaces/column-sequence-aleph-one/index.md)
is a [Moore space](../properties/moore-space.md) covered by countably
many closed discrete sets. It is
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and has [property D](../families/column-sequences/results/property-d.md).
It fails pseudonormality, normality, metrizability and countable
paracompactness. The compact columns together with the singleton tips
form a discrete family of compact sets without pairwise disjoint
open expansions.

## Proof

The [development](../families/column-sequences/values/developable.md)
and the [closed discrete cover](../families/column-sequences/results/discrete-cover.md)
work for any heights and positions. Here the first $\omega_1$ entries
of the list exhaust it. By the
[dominating list argument](column-sequence-domination.md) every
finite selection satisfies avoidance, giving
[collectionwise Hausdorffness](../families/column-sequences/results/collectionwise-hausdorff.md)
and [property D](../families/column-sequences/results/property-d.md).

The same argument excludes a common eventual bound. Thus the
[closed countable union of the columns](../families/column-sequences/results/bottom.md)
cannot be separated from the tips. This precludes pseudonormality,
normality and metrizability. The absence of a common bound also
precludes [countable paracompactness](../families/column-sequences/results/countable-paracompactness.md)
and [disjoint open expansions of the compact family](../families/column-sequences/results/compact-expansions.md). $\blacksquare$
