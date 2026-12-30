---
name: Long subalphabets obstruct the Lindelöf Σ property
kind: general
concerns: {properties: [lindelof-sigma, lindelof, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.not_lindelof_sigma
---
## Statement

Let $\mathcal F$ contain every singleton complement. Suppose
there is an uncountable subalphabet $J$ from which no sequence
is eventually in each filter member. Then the
[filter tree](filter-tree-monotonically-normal.md) is not
a [Lindelöf Σ-space](../properties/lindelof-sigma.md).

## Proof

Consider the family of child cones at the root labelled by $J$.
Every infinite subfamily has an infinite locally finite subfamily,
as in the [2-Markov obstruction](filter-tree-2-markov-obstruction.md).
Indeed, some filter member omits infinitely many of the given
labels, since otherwise an injective sequence of them would tend
to the filter. Keep the cones of those omitted labels. A star
at the root misses them all, and other points have a neighbourhood
meeting at most one. The
[Lindelöf Σ thinning bound](locally-finite-thinnings-countable-lindelof-sigma.md)
would force $J$ to be countable. $\blacksquare$
