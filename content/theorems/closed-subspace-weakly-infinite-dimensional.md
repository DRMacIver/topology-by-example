---
name: Closed subspaces of weakly infinite-dimensional spaces
kind: general
concerns:
  properties: [weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PolishSpaces.weaklyInfiniteDimensionalSpace_of_isClosedEmbedding
---
## Statement

Every closed subspace of a
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
space is weakly infinite-dimensional.

## Proof

Let $F$ be closed in $X$. Given a sequence of pairs of disjoint closed
sets in $F$, each set is closed in $X$ as well. Take partitions $L_n$
for the pairs in $X$ with empty intersection. Each $F\cap L_n$ is a
partition in $F$, since the two disjoint open sets witnessing the
partition in $X$ restrict to disjoint relatively open sets covering
$F\setminus L_n$. The restricted partitions still have empty
intersection. $\blacksquare$
