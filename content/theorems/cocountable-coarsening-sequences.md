---
name: Convergent sequences in a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [metrizable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.tendsto_iff
---
## Statement

Let $X$ be [metrizable](../properties/metrizable.md). A sequence converges to $x$ in
the [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ if and only if it converges to $x$ in $X$.

## Proof

*From $X$ to $\mathcal{C}(X)$.* Every open set of the coarsening is open in $X$.

*From $\mathcal{C}(X)$ to $X$.* If convergence to $x$ fails in $X$,
some subsequence lies outside an open neighbourhood $U$ of $x$ in $X$.
If it has a convergent subsequence in $X$, take its range together
with its limit. This is a countable compact set in $X\setminus U$,
hence closed in $X$. Otherwise the range of the original subsequence
outside $U$ is already closed. Indeed, a point of its closure outside
its range would be the limit of a subsequence, by metrizability.

In either case we have a countable closed set missing $x$ and
containing infinitely many terms. Its complement is a neighbourhood
of $x$ in the coarsening, contradicting convergence there. $\blacksquare$
