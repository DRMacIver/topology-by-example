---
name: A Lindelöf deleted square from two points with cocountable neighbourhoods
kind: general
concerns: {properties: [lindelof-deleted-square, lindelof]}
status: lean
lean: TopologyByExample.LindelofDeletedSquare.of_two_cocountable_points
---
## Statement

Suppose $X$ has distinct points $p$ and $q$ such that every
neighbourhood of either has countable complement. Then $X$ has a
[Lindelöf deleted square](../properties/lindelof-deleted-square.md).

## Proof

Deleting any one point of $X$ leaves a [Lindelöf](../properties/lindelof.md)
subspace. Indeed, at least one of $p,q$ remains. A cover member
containing that point leaves at most countably many points to cover.

Now take a relatively open cover of the deleted square. A member
containing $(p,q)$ contains the trace of a rectangle $U\times V$ for
neighbourhoods $U$ of $p$ and $V$ of $q$. The uncovered pairs lie in
the rows indexed by $X\setminus U$ and the columns indexed by
$X\setminus V$. There are only countably many such rows and columns.
Each is a copy of $X$ with one point deleted and hence has a
countable subcover. Combining these selections proves the result.
$\blacksquare$
