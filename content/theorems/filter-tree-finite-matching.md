---
name: 'Finite matchings inside an open set of a filter tree extend to homeomorphisms supported there'
kind: general
concerns: {properties: [strongly-2-homogeneous, strongly-locally-homogeneous, homogeneous]}
status: lean
lean: TopologyByExample.FilterTree.finite_matching
---
## Statement

In a [filter tree](filter-tree-monotonically-normal.md) whose filter
contains the complement of every singleton, let $x_1,\ldots,x_n$
and $y_1,\ldots,y_n$ be two lists of points of an open set $U$,
without repetitions within either list. There is a homeomorphism of
the tree taking $x_i$ to $y_i$ for all $i$ and fixing every point
outside $U$.

## Proof

Start with the identity. After the first $k$ matches have been
made, both the current image of $x_{k+1}$ and the target $y_{k+1}$
lie in $U\setminus\{y_1,\ldots,y_k\}$. Indeed, the current map fixes
the complement of $U$ and is injective. The remaining set is open
since the tree is $T_1$. Compose with a
[local involution](filter-tree-supported-swap.md) interchanging
these two points and fixing the complement of that open set.
This preserves the previous matches. $\blacksquare$
