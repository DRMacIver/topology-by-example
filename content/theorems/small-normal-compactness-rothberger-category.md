---
name: Three mutually exclusive assertions about small spaces
kind: general
status: lean
lean: TopologyByExample.TopologicalAlternatives.threeWayRestriction
concerns:
  properties: [separable, first-countable, locally-compact, normal, t2, countably-compact, compact, metrizable, rothberger, has-isolated-point, second-category]
---
## Statement

At most one of the following statements holds.

1. Every [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space of size at most $\aleph_1$ that is [countably compact](../properties/countably-compact.md) is [compact](../properties/compact.md).
2. Every [metrizable](../properties/metrizable.md) [Rothberger](../properties/rothberger.md) space is countable.
3. Some separable metrizable space of size at most $\aleph_1$ has [no isolated points](../properties/has-isolated-point.md) and is [of second category](../properties/second-category.md) in itself.

## Proof

*The first excludes the second.* By the [compactness criterion](small-normal-compactness.md) the tower number exceeds $\aleph_1$. Thus the [pseudo-intersection number also exceeds $\aleph_1$](pseudo-intersection-and-tower-at-aleph-one.md). Take any subspace of Cantor space of size $\aleph_1$. It is second countable, hence Lindelöf, so the [pseudo-intersection bound](lindelof-rothberger-below-pseudo-intersection.md) makes it Rothberger.

*The first excludes the third.* The same bound on the tower number gives
$$
\aleph_1<\mathfrak t\le\mathfrak s\le\operatorname{non}(\mathcal M)
$$
by the [tower](tower-number-le-splitting-number.md) and [splitting](splitting-number-le-meagre-uniformity.md) inequalities. This [rules out the space in 3 of size $\aleph_1$](not-meagre-uniformity-aleph-one-crowded-separable-metrizable-aleph-one-implies-not-second-category.md). A countable metrizable space without isolated points is meagre in itself since each singleton is nowhere dense.

*The third excludes the second.* The same category bound shows that 3 forces $\operatorname{non}(\mathcal M)=\aleph_1$. Thus [the bounding number is $\aleph_1$](meagre-uniformity-aleph-one-implies-bounding-number-aleph-one.md), and a [bounding scale](bounding-scale-rothberger.md) gives an uncountable Rothberger subspace of Cantor space. $\blacksquare$
