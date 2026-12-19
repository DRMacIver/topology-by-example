---
name: Compact generation on totally separated σ-compact domains
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.totally-separated, ~arg1.sigma-compact, ~arg2.metrizable, ~result.k2-space, result.frechet-urysohn]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.frechet_of_totallySeparated_sigmaCompact
---
## Statement

Let $X$ be [totally separated](../properties/totally-separated.md)
and [σ-compact](../properties/sigma-compact.md), and $Y$
[metrizable](../properties/metrizable.md). If the
[pointwise function space](../operators/pointwise-function-space.md)
$C_p(X,Y)$ is [compactly generated](../properties/k2-space.md), then it
is [Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

If $Y$ has at most one point then so does $C_p(X,Y)$. Otherwise choose
distinct $a,b\in Y$. A [clopen set separates disjoint compact sets](clopen-compact-separation.md),
so a continuous function can take the value $a$ on one and $b$ on the
other. In particular this works when the first set is finite. Since
total separation implies Hausdorffness, the
[compact obstruction](pointwise-compact-obstruction.md) shows that
every compact subspace of $X$ is scattered. A countable compact cover
of $X$ is therefore a [cover by scattered compacta](pointwise-function-space-scattered-cover.md),
giving the conclusion.

In particular, for a zero-dimensional Hausdorff σ-compact $X$ and the
discrete two-point space $2$, compact generation of $C_p(X,2)$ implies
the Fréchet–Urysohn property. Indeed clopen neighbourhoods separate
points of $X$. The same implication holds with
[sequentiality](sequential-implies-k2-space.md) as hypothesis.
$\blacksquare$
