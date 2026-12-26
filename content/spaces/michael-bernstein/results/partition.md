---
name: A Bernstein partition of integer sequence space
order: 1
status: lean
lean: TopologyByExample.MichaelModification.bern_meets
---
## Statement

In the partition $D,L$ of $\mathbb Z^{\mathbb N}$ constructed below,
every uncountable closed subset meets both $D$ and $L$.

## Proof

*Size of a closed set.* Let $F$ be uncountable and closed.
Remove from $F$ all its intersections with basic open cylinders
that meet it in at most countably many points. Only countably many
points are removed, since there are countably many cylinders. The
remaining set is closed and nonempty. Every cylinder meeting it
contains uncountably many of its points.

Inside each cylinder meeting the remaining set, take two disjoint
subcylinders meeting it, by extending the specified initial segment
up to a coordinate distinguishing two such points. Starting with
the whole space gives a binary tree of cylinders of strictly
increasing lengths along each branch. Their common point along a
branch belongs to the remaining set by closedness, and different
branches give different points. Thus $F$ has cardinality at least
$\mathfrak c$, and the ambient space has exactly this size.

*Choosing the partition.* List all uncountable closed sets in
$\mathfrak c$ steps, allowing repetitions. This is possible since a
countable base determines at most $\mathfrak c$ open sets, and the
whole space is uncountable and closed. At each step choose two
distinct points in the current set, using neither coordinate of
any earlier pair. Fewer than $\mathfrak c$ points have been used,
so the size calculation permits the choice. Let $L$ consist of the
first points of all the pairs, and let $D$ be its complement.
At the step for any specified set, the first point belongs to $L$
and the second to $D$. $\blacksquare$
