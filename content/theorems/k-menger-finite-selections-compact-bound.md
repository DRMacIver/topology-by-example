---
name: A compact bound from finite selections in a $k$-Menger space
kind: general
concerns:
  properties: [k-menger]
status: lean
lean: TopologyByExample.CoverGames.compact_bound_of_finite_blocks
---
## Statement

Let $A_0,A_1,\ldots$ be subsets of a [$k$-Menger](../properties/k-menger.md)
space. Suppose that whenever $D_n\subseteq A_n$ is finite for each $n$,
the union $\bigcup_n D_n$ lies in a compact set. Then some $A_n$ lies
in a compact set.

## Proof

Otherwise for each $n$ the open sets
$X\setminus\overline{\{y\}}$ with $y\in A_n$ form a $k$-cover.
Indeed, the saturation of any compact set $K$ is compact, since open
sets containing $K$ contain its saturation. Some $y\in A_n$ lies outside
this saturation, so $K$ misses $\overline{\{y\}}$.

Select finitely many members of each cover so that the selected sets
together form a $k$-cover. For every selected member take a point $y$
that defines it, obtaining a finite set $D_n$ of points at stage $n$.
A compact set containing $\bigcup_n D_n$ lies in none of the selected
members, a contradiction. $\blacksquare$
