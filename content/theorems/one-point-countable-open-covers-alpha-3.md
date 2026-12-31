---
name: 'Open covers testing $\alpha_3$ at infinity'
kind: general
concerns:
  properties: [alpha-3, locally-relatively-compact]
status: lean
lean: TopologyByExample.Alpha.three_onePoint_of_open_covers
---
## Statement

Suppose $X$ is [locally relatively
compact](../properties/locally-relatively-compact.md)
and has [$\alpha_3$](../properties/alpha-3.md). Assume that for each
[ultrafilter](../glossary/filter-and-ultrafilter.md) $p$ on $X$ containing
a countable set and having no limit, there is a countable open cover of $X$
with no member in $p$. Then the
[one-point compactification](../operators/one-point-compactification.md)
of $X$ has $\alpha_3$.

## Proof

The open copy of $X$ handles all its points, since it contains almost all
of each set converging to one of them. Take countably infinite sets
$S_n$ converging to $\infty$ and remove $\infty$ from each.
The sets $P\subseteq X$ for which $S_n\setminus P$ is finite for all
sufficiently large $n$ form a proper filter. Extend it to an ultrafilter
$p$. It contains $\bigcup_n S_n$ and the complement of every closed
compact subset of $X$. As each point has a closed compact neighbourhood,
$p$ has no limit in $X$.

Choose an open cover $(U_j)$ outside $p$ as in the hypothesis. The
sets $B_j=X\setminus\bigcup_{i\le j} U_i$ belong to $p$. Choose
$n_j>j$ such that $S_{n_j}\cap B_j$ is infinite, since otherwise
$X\setminus B_j$ would belong to the original filter. The set
$$
A=\bigcup_j(S_{n_j}\cap B_j)
$$
meets infinitely many of the $S_n$ in infinite sets. Each closed compact subset
of $X$ misses all sufficiently late $B_j$ by compactness and meets each
of the finitely many earlier $S_{n_j}$ in only finitely many points.
Thus $A$ converges to $\infty$. $\blacksquare$
