---
name: 'Testing $\alpha_3$ with countably supported ultrafilters'
kind: general
concerns:
  properties: [alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_of_ultrafilters
---
## Statement

Suppose that whenever an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$ containing a countable set converges to $x$, there are decreasing
sets $B_j\in p$ such that every neighbourhood of $x$ contains some
$B_j$. Then $X$ has [$\alpha_3$](../properties/alpha-3.md).

## Proof

For countably infinite sets $S_n$ converging to $x$, take the filter of
sets $P$ for which $S_n\setminus P$ is finite for all sufficiently
large $n$. The intersection of two such sets still has this property.
The filter omits the empty set and contains both $\bigcup_n S_n$ and
every neighbourhood of $x$.

Extend it to an ultrafilter $p$ and take the sets $B_j$ in the statement.
For each $j$ there is an $n_j>j$ with $S_{n_j}\cap B_j$ infinite,
since otherwise the complement of $B_j$ would belong to the filter.
The set
$$
A=\bigcup_j(S_{n_j}\cap B_j)
$$
meets infinitely many of the $S_n$ in infinite sets. A neighbourhood
of $x$ contains all the later $B_j$ and misses only finitely many
points of each of the finitely many earlier $S_{n_j}$. Thus $A$
converges to $x$. $\blacksquare$
