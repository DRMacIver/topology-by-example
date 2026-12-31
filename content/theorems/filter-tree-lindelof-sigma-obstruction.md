---
name: 'A filter tree is not a Lindelöf Σ-space if no sequence in some uncountable set of letters converges along the filter'
kind: general
concerns: {properties: [lindelof-sigma, lindelof, anticompact]}
status: lean
lean: TopologyByExample.FilterTree.not_lindelof_sigma
---
## Statement

Let $\mathcal F$ be a filter on a set $I$ containing the complement of every
singleton. Suppose there is an uncountable set $J\subseteq I$ such that no
sequence in $J$ is eventually in every member of $\mathcal F$. Then the
[filter tree](filter-tree-monotonically-normal.md) of $\mathcal F$ is not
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
