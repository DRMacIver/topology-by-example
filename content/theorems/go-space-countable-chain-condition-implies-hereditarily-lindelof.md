---
name: 'Generalized ordered spaces with the countable chain condition are hereditarily Lindelöf'
kind: implication
hypotheses: [go-space, countable-chain-condition]
conclusion: hereditarily-lindelof
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.hereditarilyLindelof
cross_ids:
  pi-base: [T000277]
---
## Statement

Every generalized ordered space satisfying the countable chain condition is hereditarily Lindelöf.

## Proof

Every subset $S$ has a countable cofinal subset. If $S$ has a
greatest element, take just that element. Otherwise choose a maximal
disjoint family of nonempty open intervals with right endpoint in $S$.
The family is countable by the countable chain condition, and its
right endpoints are cofinal. Indeed, above any $s\in S$ there are
three further points of $S$, so some chosen interval must meet the
interval between the first and last of these points. Reversing the
order gives a countable coinitial subset too.

Take an open cover of a subspace, using ambient open sets. Refine
the cover using all convex neighbourhoods contained in cover members. Choose a maximal
disjoint family of interiors of these neighbourhoods, discarding
empty interiors. There are only countably many chosen interiors.

Fix one chosen interior and a point $p$ in it. Consider the union
of all refining neighbourhoods meeting this interior. For each $z$
in this union, the interval between $p$ and $z$ is covered by two
original cover members, since the two convex neighbourhoods in
question intersect. Keep such a pair for each point of a countable
cofinal and a countable coinitial subset of the union. Together
these pairs cover the union. Repeating this for each chosen interior
covers the subspace by maximality, using only countably many sets.
$\blacksquare$
