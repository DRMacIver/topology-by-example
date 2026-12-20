---
name: Countable-dimensional spaces with unique sequential limits are well-filtered
kind: implication
hypotheses: [unique-sequential-limits, countable-dimensional]
conclusion: well-filtered
status: lean
lean: TopologyByExample.UniqueLimits.wellFiltered_of_countableDimensional
---
## Statement

Every [countable-dimensional](../properties/countable-dimensional.md) space
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

Write $X$ as a countable union of [zero-dimensional](../properties/zero-dimensional.md)
subspaces $Z_n$. By the [intersection criterion](unique-limits-filtered-intersection.md)
it suffices to consider a nonempty subspace $F$ in which every sequence
of nonempty open sets has a common point.

Some $F\cap Z_n$ is dense in $F$. Otherwise the complements in $F$ of
the closures of these traces would be nonempty open sets with empty
intersection. Any two nonempty open sets of the dense trace intersect,
since the open sets of $F$ inducing them intersect in a nonempty open set.
Yet $Z_n$ is Hausdorff, since it has a clopen base and
[$X$ is $T_1$](unique-sequential-limits-implies-t1.md).
Thus the dense trace consists of a single point. That point is closed,
so $F$ is a singleton. $\blacksquare$
