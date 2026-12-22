---
name: Simultaneous counterexamples to compactness and countable extent
kind: general
status: lean
lean: TopologyByExample.smallNormal_both_fail_iff
concerns:
  properties: [separable, first-countable, locally-compact, normal, t2, countably-compact, compact, countable-extent]
---
## Statement

Consider the [separable](../properties/separable.md) [first countable](../properties/first-countable.md) [locally compact](../properties/locally-compact.md) [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) spaces of size at most $\aleph_1$. The following are equivalent.

1. The class contains both a [countably compact](../properties/countably-compact.md) [noncompact](../properties/compact.md) space and a space with an uncountable closed discrete subset.
2. The [tower number](../axioms/tower-number-aleph-one.md) equals $\aleph_1$ and Cantor space contains an uncountable [$Q$-set](small-normal-extent.md).

## Proof

*From the spaces to the two conditions.* The [compactness criterion](small-normal-compactness.md) gives $\mathfrak t\le\aleph_1$, hence equality by [uncountability](tower-number-uncountable.md). The [extent criterion](small-normal-extent.md) gives the $Q$-set.

*From the two conditions to the spaces.* Take the [initial part of the Franklin–Rajagopalan space](../spaces/franklin-rajagopalan-initial/index.md), which is [countably compact](../spaces/franklin-rajagopalan-initial/countably-compact.md) when $\mathfrak t=\aleph_1$ and [noncompact](../spaces/franklin-rajagopalan-initial/lindelof.md). For the second space take the [branch space](small-normal-extent.md) on $\aleph_1$ points of the $Q$-set. Its tips form the required closed discrete subset. $\blacksquare$
