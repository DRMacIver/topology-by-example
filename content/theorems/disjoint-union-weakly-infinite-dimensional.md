---
name: Weak infinite dimension of disjoint unions
kind: general
concerns: {properties: [weakly-infinite-dimensional]}
status: lean
lean: TopologyByExample.WeaklyInfiniteDimensionalSpace.sigma
---
## Statement

The topological disjoint union of any family of
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
spaces is weakly infinite-dimensional.

## Proof

Given a sequence of pairs of disjoint closed sets, restrict it to each
summand. On each summand choose a sequence of partitions for those
pairs with empty total intersection.

For each index take the union of the corresponding partitions across
the summands. This set is closed since its trace on each summand is
closed. Taking the unions of the two families of supporting open sets
exhibits it as a partition for the original pair. Every point misses
one of the partitions on its own summand, so the global partitions
also have empty total intersection. $\blacksquare$
