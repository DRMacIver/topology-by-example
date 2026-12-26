---
name: A disjoint sum is $LC^1$ iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: lc-one
status: lean
lean: TopologyByExample.LocalHomotopy.sum_lcOne_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[$LC^1$](../properties/lc-one.md) if and only if both summands are $LC^1$.

## Proof

*Suppose both summands are $LC^1$.* Let $U$ be a neighbourhood of $x$
in the sum, and let $S$ be the summand containing $x$. In $U \cap S$
choose a path connected neighbourhood $V$ of $x$ in $S$ such that any
two paths in $V$ with the same endpoints are homotopic in $U \cap S$
relative to those endpoints. Since $S$ is open, $V$ is a neighbourhood
in the sum. The same homotopies take values in $U$.

*Suppose the sum is $LC^1$.* A neighbourhood $U$ of $x$ in a summand $S$
is a neighbourhood in the sum since $S$ is open. Apply $LC^1$ in the sum
to $U$. The resulting path connected neighbourhood lies inside $U$, as
do the homotopies relative to endpoints, so they give $LC^1$ in $S$.
$\blacksquare$
