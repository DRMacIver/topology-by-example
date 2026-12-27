---
name: 'Countable closed covers and weak infinite-dimensionality'
kind: general
concerns: {properties: [weakly-infinite-dimensional, completely-normal]}
status: lean
lean: TopologyByExample.WeakProduct.Dimension.weak_of_cover
---
## Statement

Suppose a [completely normal](../properties/completely-normal.md)
space $X$ is covered by a nonempty countable family of closed
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md)
subspaces. Then $X$ is weakly infinite-dimensional.

## Proof

Given a sequence of disjoint closed pairs in $X$, distribute its
indices among the covering subspaces in disjoint infinite blocks.
On each subspace $F$ take partitions between the traces of its
assigned pairs with empty common intersection.

*Extending one partition.* For a pair $A,B$ and a relative partition
in $F$, let $U,V$ be its disjoint relatively open sides, containing
$A\cap F,B\cap F$ respectively. The sets $A\cup U$ and $B\cup V$
are separated. Indeed the closure of $A\cup U$ lies in
$A\cup(F\setminus V)$, a closed set missing $B\cup V$. The closure of
$B\cup V$ similarly lies in $B\cup(F\setminus U)$, which misses
$A\cup U$. Complete normality now gives disjoint open expansions of
these sets. The complement of their union is an ambient partition
between $A$ and $B$ whose trace in $F$ lies in the given partition.

*Empty intersection.* Any point belongs to some $F$. One of its
assigned partitions misses that point, and the corresponding ambient
partition still misses it. $\blacksquare$
