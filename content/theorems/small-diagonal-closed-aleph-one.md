---
name: Closed sets of size at most $\aleph_1$ and the small diagonal
kind: general
concerns: {properties: [small-diagonal, countable-sets-closed]}
status: lean
lean: TopologyByExample.SmallDiagonal.of_closed_alephOne
---
## Statement

Suppose every subset of $X$ of cardinality at most $\aleph_1$ is closed.
Then $X$ has a [small diagonal](../properties/small-diagonal.md).

## Proof

From any uncountable family of pairs off the diagonal take a set
$T$ of $\aleph_1$ distinct pairs. Let $A$ and $B$ be its first and
second projections. For any $x\in X$ the sets $A\setminus\{x\}$ and
$B\setminus\{x\}$ are closed, since each has cardinality at most
$\aleph_1$. The product of their complements is an open neighbourhood
of $(x,x)$ missing $T$. Thus the closure of $T$ misses the diagonal.
$\blacksquare$
