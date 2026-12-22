---
name: Four conditions for nine simultaneous counterexamples
kind: general
status: lean
lean: TopologyByExample.TopologicalAlternatives.nine_failures_iff
concerns:
  properties: [countably-compact, sequentially-compact, first-countable, locally-compact, normal, separable, t2, compact, lindelof, rothberger, hereditarily-separable, perfectly-normal, linearly-orderable, countable-chain-condition, has-isolated-point, metrizable, second-category, cardinality-at-most-c, countable-extent]
---
## Statement

Consider the following nine kinds of space. Call a space *small* if it has at most $\aleph_1$ points.

1. A [countably compact](../properties/countably-compact.md) space with a base of size at most $\aleph_1$ that fails to be [sequentially compact](../properties/sequentially-compact.md).
2. A small [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space that is countably compact and noncompact.
3. A small [Lindelöf](../properties/lindelof.md) space that fails to be [Rothberger](../properties/rothberger.md).
4. A [hereditarily separable](../properties/hereditarily-separable.md) compact Hausdorff space that fails to be [perfectly normal](../properties/perfectly-normal.md).
5. A nonseparable [linearly ordered space](../properties/linearly-orderable.md) with the [countable chain condition](../properties/countable-chain-condition.md).
6. A small separable [metrizable](../properties/metrizable.md) space with [no isolated points](../properties/has-isolated-point.md) that is [of second category](../properties/second-category.md) in itself.
7. A [compact](../properties/compact.md) Hausdorff space of [size at most continuum](../properties/cardinality-at-most-c.md) that fails to be sequentially compact.
8. A small separable first countable locally compact normal Hausdorff space with an uncountable [closed discrete subset](../properties/countable-extent.md).
9. An uncountable metrizable Rothberger space.

These examples coexist if and only if the [covering](../axioms/meagre-covering-aleph-one.md) and [uniformity](../axioms/meagre-uniformity-aleph-one.md) numbers of the meagre ideal both equal $\aleph_1$, Cantor space contains an uncountable [$Q$-set](small-normal-extent.md), and the ordered space in 5 exists.

## Proof

It suffices to find **3, 5, 6 and 8**. Indeed 3 is equivalent to $\operatorname{cov}(\mathcal M)=\aleph_1$ by the [least size of a non-Rothberger Lindelöf space](meagre-covering-non-rothberger.md). For 6, a countable crowded metrizable space is meagre in itself. At size $\aleph_1$ the [category bound](not-meagre-uniformity-aleph-one-crowded-separable-metrizable-aleph-one-implies-not-second-category.md) and the [example in Baire space](meagre-uniformity-aleph-one-crowded-second-category-baire.md) give exactly $\operatorname{non}(\mathcal M)=\aleph_1$. The [$Q$-set criterion](small-normal-extent.md) gives the equivalence for 8.

Now suppose we have these four spaces. By [Jones's inequality](not-two-pow-aleph-one-eq-c-separable-normal-implies-countable-extent.md), 8 gives $2^{\aleph_1}=\mathfrak c$. Also
$$
\aleph_1\le\mathfrak t\le\mathfrak s\le\operatorname{non}(\mathcal M)=\aleph_1
$$
by [uncountability of the tower number](tower-number-uncountable.md) and the [tower](tower-number-le-splitting-number.md) and [splitting](splitting-number-le-meagre-uniformity.md) inequalities. Thus the [Cantor cube on $\omega_1$ coordinates](../spaces/cantor-cube-omega-one/sequentially-compact.md) serves for both 1 and 7. Its finite-coordinate cylinders form a base of size $\aleph_1$. The [tower construction](small-normal-compactness.md) gives 2.

Finally [the bounding number is $\aleph_1$](meagre-uniformity-aleph-one-implies-bounding-number-aleph-one.md). The [one-point compactification of Todorčević's strong S-space](../spaces/one-point-todorcevic-strong-s/index.md) gives 4 since it fails [first countability](countably-compact-perfectly-normal-implies-first-countable.md). A [bounding scale with the finite sets](bounding-scale-rothberger.md) gives 9. $\blacksquare$
