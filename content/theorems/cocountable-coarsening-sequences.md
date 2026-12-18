---
name: Convergent sequences in a cocountable coarsening
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [compact, metrizable, sequential, unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.tendsto_iff
---
## Statement

Let $X$ be [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md). A sequence converges to $x$ in
the [cocountable coarsening](../operators/cocountable-coarsening.md)
$\mathcal{C}(X)$ if and only if it converges to $x$ in $X$.

## Proof

*From $X$ to $\mathcal{C}(X)$.* Every open set of the coarsening is open in $X$.

*From $\mathcal{C}(X)$ to $X$.* If convergence to $x$ fails in $X$,
some subsequence lies outside an open neighbourhood $U$ of $x$ in $X$.
The compact metrizable space $X\setminus U$ contains a convergent
subsequence of this subsequence and its limit. Together they form a
countable compact subset $K$ of $X\setminus U$. It is closed in $X$,
so $X\setminus K$ is open in the coarsening. This neighbourhood of
$x$ misses infinitely many terms, contradicting convergence there. $\blacksquare$
