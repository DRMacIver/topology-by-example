---
name: 'Relative compactness and $\alpha_3$ in hereditarily realcompact spaces'
kind: general
concerns:
  properties: [hereditarily-realcompact, alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_of_hereditary_realcompact_absorption
---
## Statement

Let $X$ be [hereditarily realcompact](../properties/hereditarily-realcompact.md).
Suppose that for each $x\in X$ there is a set $V$ satisfying both
of the following conditions.

* Every open cover of $X$ has a finite subfamily covering $V$.
* Whenever every neighbourhood of $x$ misses only finitely many points
  of a set $S$, so does $V$.

Then $X$ has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let $S_n$ be countably infinite sets converging to
$x$. The sets $P$ such that $S_n\setminus P$ is finite for all
sufficiently large $n$ form a proper filter. It contains $V$ and
every neighbourhood of $x$. Extend it to an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$.

The space $X$ is [realcompact](hereditarily-realcompact-implies-realcompact.md)
and hence [Hausdorff](realcompact-implies-hausdorff.md).
Since $X\setminus\{x\}$ is realcompact, the
[countable family lemma](realcompact-puncture-ultrafilter-base.md)
gives decreasing $B_j\in p$ such that every neighbourhood of $x$
contains some $B_j$.

For each $j$ choose $n_j>j$ with $S_{n_j}\cap B_j$ infinite.
Otherwise $X\setminus B_j$ would belong to the original filter.
The union of these intersections is countably infinite and meets
infinitely many of the $S_n$ in infinite sets. Each neighbourhood contains
all but finitely many of the intersections entirely and misses
only finitely many points of each of the others. The union therefore
converges to $x$. $\blacksquare$
