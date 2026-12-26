---
name: "Ultranormality and covering dimension zero"
kind: general
concerns: {properties: [ultranormal, finite-dimensional]}
status: lean
lean: TopologyByExample.coveringDimLe_zero_iff_ultranormal
---
## Statement

A space $X$ is [ultranormal](../properties/ultranormal.md) if and
only if it has [covering dimension](../properties/finite-dimensional.md)
at most zero. Equivalently every finite open cover has an open
shrinking by pairwise disjoint sets still covering $X$.

## Proof

Suppose $X$ is ultranormal. For each member $U$ of a finite open
cover in turn, the complement of the union of the other members is
closed and lies in $U$. Separate that closed set from $X\setminus U$
by a clopen set and replace $U$ with the clopen set. The family still
covers $X$. Once all members are clopen, remove the union of the earlier
members from each to get a disjoint open shrinking.

Conversely, for disjoint closed $A,B$ shrink the open cover
$(X\setminus B,X\setminus A)$ to a disjoint open cover.
The first set of the shrinking contains $A$, misses $B$ and has
open complement. $\blacksquare$
