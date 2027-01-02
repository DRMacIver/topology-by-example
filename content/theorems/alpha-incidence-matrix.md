---
name: 'Realising cofinite selection for a prescribed class of overlapping arrays'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1, countable, t2, almost-discrete, strongly-frechet-urysohn]
  operators: [countable-power]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Overlap.matrix_topology
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Write $D=\mathbb N^2$, $o=(0,0)$ and $R_i=\{i\}\times\mathbb N$.
Let $u$ be an [ultrafilter](../glossary/filter-and-ultrafilter.md)
on $D$ containing no $R_i$ but containing every $A$ for which
$R_i\setminus A$ is finite for all $i$.

Let $\mathcal P$ be any class of arrays $(S_n)$ of subsets of $D$
containing all pairwise disjoint arrays. Suppose that for every
array in $\mathcal P$ there is an infinite $J\subseteq\mathbb N$
such that $\bigcup_{n\in J}S_n\notin u$.

There is a [Hausdorff](../properties/t2.md)
[almost discrete](../properties/almost-discrete.md) topology on $D$
with [$\alpha_{1.5}$](../properties/alpha-1-5.md) and without
[$\alpha_1$](../properties/alpha-1.md), whose
[countable power](../operators/countable-power.md) is
[strongly Fréchet–Urysohn](../properties/strongly-frechet-urysohn.md).
Each $R_i$ converges to $o$ and every set converging to $o$ lies
outside $u$. At every point $x$, each array in $\mathcal P$ of
countably infinite sets converging to $x$ admits a set $A$
converging to $x$ for which $S_n\setminus A$ is finite for
infinitely many $n$.

## Proof

*The ideal.* Take the ideal of all sets outside $u$. In the
[matrix construction](../families/power-alpha-matrices/index.md)
use $\alpha_{1.5}$ as the positive property and $\alpha_1$ as
the negative one. The hypothesis on the standard rows ensures that
each is in the ideal and that no member of the ideal captures all
of them cofinitely. Every sequence of disjoint infinite sets has
a subunion of infinitely many members in the ideal, by the
hypothesis on $\mathcal P$. This gives the positive requirement.

*Protecting extra amalgamations.* Use the
[recursion choosing tests for the countable power](../families/power-alpha-matrices/results/tests.md).
Change only the step protecting amalgamations. When each $S_n$
is infinite and meets each old test in a finite set, $S_0$ is in
the ideal and $(S_n)\in\mathcal P$, choose the cutoffs there as
usual. Their union of tails $V$ meets every old test in a finite
set and contains almost all of each $S_n$. Indeed each old test
has a sequence of cutoffs beyond which it misses the corresponding
tails. There are fewer than $\mathfrak p$ such sequences, so one
can eventually dominate them all by
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md).

Choose $J$ by the hypothesis on the original array. Protect
$V\cap\bigcup_{n\in J}S_n$. This is in the ideal and contains
almost all of $S_n$ for every $n\in J$. Later tests meet it only
finitely, just as for the original protected sets. All disjoint
arrays still receive the required selections.

*The topology.* Take the corner topology given by the tests.
The admissible sets are exactly the sets converging to $o$, and
each lies in the ideal. Every array of admissible infinite sets
in $\mathcal P$ was therefore eligible for the amended step.
No infinite set converges to any isolated point. The standard
rows converge to $o$ and witness failure of $\alpha_1$. In
particular $o$ is nonisolated. The space is Hausdorff because each
singleton is closed and every point except $o$ is isolated. The
[power argument](../families/power-alpha-matrices/results/power.md)
is unchanged, giving a Fréchet–Urysohn countable power. Such a
power is [strongly Fréchet–Urysohn](countable-power-frechet-implies-strongly-frechet-urysohn.md).
$\blacksquare$
