---
name: 'Networks and closed discrete kernels in weak products of metrizable spaces'
kind: general
concerns: {properties: [metrizable, meta-lindelof, van-douwen-d-space, sigma-locally-finite-base]}
status: lean
lean: TopologyByExample.WeakProduct.metric_networks
---
## Statement

Every [weak product](weak-products-normality.md) of
[metrizable](../properties/metrizable.md) spaces is
[Collins–Roscoe](weak-products-collins-roscoe.md),
[monotonically monolithic](monotonically-monolithic-hereditary-d.md)
and admits a [dense point-countable pointed open cover](pointed-covers-countable-labels.md).
Every subspace is [meta-Lindelöf](../properties/meta-lindelof.md)
and a [D-space](../properties/van-douwen-d-space.md).

## Proof

Each factor has a [σ-locally finite base](metrizable-implies-sigma-locally-finite-base.md).
Each point lies in only finitely many members of each layer,
hence in only countably many basic sets. Assign these sets to the
point. A basic neighbourhood $V$ of $x$ inside a given open $U$
then belongs to the family assigned to each $y\in V$, proving
the Collins–Roscoe condition. Labelling each nonempty basic set by
any of its points gives the required pointed cover.

The [Collins–Roscoe property](weak-products-collins-roscoe.md)
and [the cover condition](weak-products-pointed-covers.md) both
pass to the weak product. The first implies
[monotone monolithicity](collins-roscoe-monotone-monolithicity.md)
and the [hereditary meta-Lindelöf property](collins-roscoe-hereditary-meta-lindelof.md).
As the product is T₁, monotone monolithicity gives
[the D-property in every subspace](monotonically-monolithic-hereditary-d.md). $\blacksquare$
