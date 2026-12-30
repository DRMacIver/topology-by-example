---
name: A T₁ 2-Markov Menger P-space has only countably many pairwise disjoint uncountable closed sets
kind: general
concerns: {properties: [p-space, 2-markov-menger, t1]}
status: lean
lean: TopologyByExample.PSpace.countable_large_closed
---
## Statement

Every pairwise disjoint family of uncountable closed sets in a
[$T_1$](../properties/t1.md) [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md) is countable.

## Proof

If there were uncountably many sets, choose $\aleph_1$ distinct points
in each, giving the rows of a [grid](locally-finite-grid-obstructs-2-markov-menger.md).
Any countable subfamily of the given sets is locally finite.
At a point $x$, take the complement of the union of those members
of the subfamily missing $x$. This is open by the P-space property
and meets at most one member by disjointness. Thus every infinite
family of rows can be thinned to a countably infinite locally finite
family. The same holds for the singletons in each row because
singletons are closed. The grid obstruction gives a contradiction. $\blacksquare$
